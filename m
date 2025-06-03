From: "MikeHorn-git" <MikeHorn-git@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] recuperabit: init at 1.1.6-unstable-2025-03-02
Date: Tue, 03 Jun 2025 07:47:24 +0000
Message-ID: <412370.rc2123018047@nixpkgs.nixlore.dev>
In-Reply-To: <412370.rc2122775991@nixpkgs.nixlore.dev>
References: <412370@nixpkgs.nixlore.dev> <412370.rc2122775991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412370#discussion_r2123018047
X-GitHub-Login: MikeHorn-git
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/recuperabit/package.nix b/pkgs/by-name/re/recuperabit/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "recuperabit";
> +  version = "1.1.6-unstable-2025-03-02";

Thanks. Done.
