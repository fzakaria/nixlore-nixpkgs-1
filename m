From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Thu, 20 Feb 2025 10:35:25 +0000
Message-ID: <375929.rc1963307076@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1963281916@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1963281916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1963307076
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +  pname = "console-setup";
> +  version = "1.234";
> +
> +  src = fetchFromGitLab {
> +    domain = "salsa.debian.org";
> +    owner = "installer-team";
> +    repo = "console-setup";
> +    rev = finalAttrs.version;

Not sure if `fetchFromGitLab` supports it though...
