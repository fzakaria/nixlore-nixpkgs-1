From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Thu, 30 Jan 2025 18:45:27 +0000
Message-ID: <375929.rc1936120337@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1934519832@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1934519832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1936120337
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "console-setup";
> +  version = "1.233";
> +
> +  # Git repo: https://salsa.debian.org/installer-team/console-setup.git
> +  # But it seems to be offline

I'm getting the following error:
```
fatal: unable to access 'https://salsa.debian.org/installer-team/console-setup.git/': Could not resolve host: salsa.debian.org
```
