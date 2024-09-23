From: "Elias Ainsworth" <pilum-murialis.toge@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mamelon: update description
Date: Mon, 23 Sep 2024 16:09:37 +0000
Message-ID: <343995.patch.384ac2782e03@nixpkgs.nixlore.dev>
In-Reply-To: <343995@nixpkgs.nixlore.dev>
References: <343995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343995/commits/384ac2782e031ce7dd9a4ecc7339fc44a916d218
X-GitHub-Login: Elias-Ainsworth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/data/fonts/mamelon/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/data/fonts/mamelon/default.nix b/pkgs/data/fonts/mamelon/default.nix
index fc727c37bafe..3ab98973a680 100644
--- a/pkgs/data/fonts/mamelon/default.nix
+++ b/pkgs/data/fonts/mamelon/default.nix
@@ -25,7 +25,13 @@ stdenvNoCC.mkDerivation {
   meta = {
     description = "Mamelon Hi-Regular";
     longDescription = ''
-      マメロン Hi Regularは、デジタル時代の日常語と俗語の文章表現の視覚化と共有を目的とした書体です。令和2年の昨今、スマホやタブレット端末、PC環境では明朝体やゴシック体を用いることがもっぱら。そこに「丸形書体」という選択肢を導入することで、これまでアナログとデジタルの間で抜け落ちてしまっていた感情表現や、漢字が多いだけで苦痛と感じる状況に何かしらの変化が生まれることを期待しています。
+      マメロン Hi Regularは、デジタル時代の日常語と俗語の文章
+      表現の視覚化と共有を目的とした書体です。令和2年の昨今、
+      スマホやタブレット端末、PC環境では明朝体やゴシック体を
+      用いることがもっぱら。そこに「丸形書体」という選択肢を
+      導入することで、これまでアナログとデジタルの間で抜け
+      落ちてしまっていた感情表現や、漢字が多いだけで苦痛と感じる
+      状況に何かしらの変化が生まれることを期待しています。
     '';
     homepage = "https://moji-waku.com";
     license = lib.licenses.gpl3Plus;
