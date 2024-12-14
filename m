From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sla2pdf: init at 0.0.1
Date: Sat, 14 Dec 2024 15:45:31 +0000
Message-ID: <364909.rc1885102011@nixpkgs.nixlore.dev>
In-Reply-To: <364909.rc1885078128@nixpkgs.nixlore.dev>
References: <364909@nixpkgs.nixlore.dev> <364909.rc1885078128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364909#discussion_r1885102011
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  python3,
> +  fetchFromGitHub,
> +  scribus,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "sla2pdf";
> +  version = "0.0.1-unstable-2023-05-17";

added:
https://github.com/NixOS/nixpkgs/blob/c9b56c55ab4866b956805b71b0c780aa25ccb111/pkgs/by-name/sl/sla2pdf/package.nix#L11
