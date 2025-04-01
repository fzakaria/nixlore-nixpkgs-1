From: "deftdawg" <deftdawg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code2prompt: 1.1.0 -> 2.0.0+git-2025-03-31
Date: Tue, 01 Apr 2025 13:01:47 +0000
Message-ID: <395070.rc2022811358@nixpkgs.nixlore.dev>
In-Reply-To: <395070.rc2022789456@nixpkgs.nixlore.dev>
References: <395070@nixpkgs.nixlore.dev> <395070.rc2022789456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395070#discussion_r2022811358
X-GitHub-Login: deftdawg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/code2prompt/package.nix b/pkgs/by-name/co/code2prompt/package.nix
> @@ -4,31 +4,31 @@
>    rustPlatform,
>    pkg-config,
>    openssl,
> +  perl,

mentioned it in the desc, OpenSSL causes this build to fail when Perl isn't available, maybe that should be a fix to the deps of  OpenSSL though? 🤔
