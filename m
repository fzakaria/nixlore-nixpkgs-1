From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch: 2.7.6 -> 2.8
Date: Tue, 13 May 2025 18:40:53 +0000
Message-ID: <406766.rc2087427943@nixpkgs.nixlore.dev>
In-Reply-To: <406766.patch.c20664265ce2@nixpkgs.nixlore.dev>
References: <406766@nixpkgs.nixlore.dev> <406766.patch.c20664265ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406766#discussion_r2087427943
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gnupatch/default.nix b/pkgs/tools/text/gnupatch/default.nix
> @@ -8,36 +8,13 @@
>  
>  stdenv.mkDerivation rec {

Please switch to `finalAttrs`
