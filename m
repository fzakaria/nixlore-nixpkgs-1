From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mox: 0.0.10 -> 0.0.14
Date: Wed, 05 Feb 2025 04:58:02 +0000
Message-ID: <377351.rc1942247503@nixpkgs.nixlore.dev>
In-Reply-To: <377351.patch.1ac75001649e@nixpkgs.nixlore.dev>
References: <377351@nixpkgs.nixlore.dev> <377351.patch.1ac75001649e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377351#discussion_r1942247503
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
> @@ -6,13 +6,13 @@
> [...]
>    pname = "mox";
> -  version = "0.0.10";
> +  version = "0.0.14";
>  
>    src = fetchFromGitHub {
>      owner = "mjl-";
>      repo = "mox";
>      rev = "v${version}";

nit: use `tag` instead of `rev` in future for tags.
