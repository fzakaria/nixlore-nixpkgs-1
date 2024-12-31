From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: 1.0.0 -> 1.0.1
Date: Tue, 31 Dec 2024 21:09:20 +0000
Message-ID: <369782.rc1900267746@nixpkgs.nixlore.dev>
In-Reply-To: <369782@nixpkgs.nixlore.dev>
References: <369782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369782#discussion_r1900267746
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghostty/linux.nix b/pkgs/by-name/gh/ghostty/linux.nix
> @@ -164,8 +155,6 @@ stdenv.mkDerivation (finalAttrs: {
>      versionCheckHook
>    ];
>  
> -  doInstallCheck = true;

This disables versionCheckHook. It should not be removed
