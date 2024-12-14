From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sla2pdf: init at 0.0.1
Date: Sat, 14 Dec 2024 15:46:58 +0000
Message-ID: <364909.rc1885102381@nixpkgs.nixlore.dev>
In-Reply-To: <364909.rc1885077935@nixpkgs.nixlore.dev>
References: <364909@nixpkgs.nixlore.dev> <364909.rc1885077935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364909#discussion_r1885102381
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/sla2pdf/package.nix b/pkgs/by-name/sl/sla2pdf/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "sla2pdf";
> +  version = "0.0.1-unstable-2023-05-17";
> +
> +  src = fetchFromGitHub {
> +    owner = "sla2pdf-team";
> +    repo = "sla2pdf";
> +    rev = "1524e6ca490da71eb201ff13bf32ef7206b0e4ef";
> +    sha256 = "sha256-mvZ6Es8TLJmNwdacRJ3Gw5z0nI6xW1igz50yjIFBUds=";

changed:
https://github.com/NixOS/nixpkgs/blob/c9b56c55ab4866b956805b71b0c780aa25ccb111/pkgs/by-name/sl/sla2pdf/package.nix#L17
