From: "afermg" <afermg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pynng: init at 0.8.1-unstable-2025-05-14
Date: Sat, 05 Jul 2025 03:47:06 +0000
Message-ID: <420566.rc2186502557@nixpkgs.nixlore.dev>
In-Reply-To: <420566.rc2184523254@nixpkgs.nixlore.dev>
References: <420566@nixpkgs.nixlore.dev> <420566.rc2184523254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420566#discussion_r2186502557
X-GitHub-Login: afermg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pynng/default.nix b/pkgs/development/python-modules/pynng/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +  pname = "pynng";
> +  version = "0.8.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "codypiersall";
> +    repo = "pynng";
> +    rev = "2179328f8a858bbb3e177f66ac132bde4a5aa859";

I chose to use the unstable verison and updated the version+commit+PR title
