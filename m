From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmsquic: init at 2.4.7
Date: Fri, 03 Jan 2025 16:21:32 +0000
Message-ID: <370390.rc1901950095@nixpkgs.nixlore.dev>
In-Reply-To: <370390.rc1901944473@nixpkgs.nixlore.dev>
References: <370390@nixpkgs.nixlore.dev> <370390.rc1901944473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370390#discussion_r1901950095
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libmsquic/package.nix b/pkgs/by-name/li/libmsquic/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  stdenv,
> +  fetchFromGitHub,
> +  cmake,
> +  lttng-tools,
> +  libatomic_ops,
> +  perl,
> +  coreutils,
> +  ...

Sorry, its been a while since I packaged for nixpkgs. Fixing.
