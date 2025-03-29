From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profanity: 0.14.0 -> 0.15.0
Date: Sat, 29 Mar 2025 10:04:58 +0000
Message-ID: <393916.rc2019766792@nixpkgs.nixlore.dev>
In-Reply-To: <393916.patch.02e96534a603@nixpkgs.nixlore.dev>
References: <393916@nixpkgs.nixlore.dev> <393916.patch.02e96534a603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393916#discussion_r2019766792
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -39,13 +39,13 @@
>  
>  stdenv.mkDerivation rec {

Extra credit if you convert this to `stdenv.mkDerivation (finalAttrs: …)`.
