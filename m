From: "t4ccer" <t4ccer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aiken: 1.0.29-alpha -> 1.1.2
Date: Sat, 14 Sep 2024 20:17:52 +0000
Message-ID: <341797.rc1759802178@nixpkgs.nixlore.dev>
In-Reply-To: <341797.patch.fe6168c312aa@nixpkgs.nixlore.dev>
References: <341797@nixpkgs.nixlore.dev> <341797.patch.fe6168c312aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341797#discussion_r1759802178
X-GitHub-Login: t4ccer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ai/aiken/package.nix b/pkgs/by-name/ai/aiken/package.nix
> @@ -10,16 +10,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "aiken";
> -  version = "1.0.29-alpha"; # all releases are 'alpha'
> +  version = "1.1.2"; # all releases are 'alpha'

Moved to https://github.com/NixOS/nixpkgs/pull/339394. I want this comment removed
