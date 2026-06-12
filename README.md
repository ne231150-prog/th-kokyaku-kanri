# TH 顧客管理 React + Supabase版

## 使い方
1. Supabaseで新規プロジェクト作成
2. `supabase/schema.sql` をSQL Editorで実行
3. `.env.example` を `.env` にコピー
4. Supabaseの Project URL と anon key を `.env` に貼る
5. `npm install`
6. `npm run dev`

## 公開
VercelまたはNetlifyにアップロードし、環境変数を設定してください。

## 注意
この版はプロトタイプです。店舗IDとパスワードを独自テーブルで管理しています。実運用ではSupabase Auth、パスワードハッシュ化、厳格なRLS、監査ログ、バックアップを入れてください。
