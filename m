From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pterm: init at 6.0.4
Date: Mon, 30 Oct 2023 22:20:17 +0000
Message-ID: <264288.rc1376859895@nixpkgs.nixlore.dev>
In-Reply-To: <264288.rc1375614895@nixpkgs.nixlore.dev>
References: <264288@nixpkgs.nixlore.dev> <264288.rc1375614895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264288#discussion_r1376859895
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pt/pterm/package.nix b/pkgs/by-name/pt/pterm/package.nix
> @@ -0,0 +1,44 @@
> +{ lib
> +, gcc11Stdenv

@eclairevoyant discussed the error with one of the developers of pterm and he recommended the following patch.

Going to work on making sure that gets upstreamed to pterm but Ive confirmed the binary is working as intended post-patch.
