From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.connected-components-3d: init at 3.22.0
Date: Sun, 26 Jan 2025 19:29:20 +0000
Message-ID: <376480.rc1929856706@nixpkgs.nixlore.dev>
In-Reply-To: <376480.rc1929787821@nixpkgs.nixlore.dev>
References: <376480@nixpkgs.nixlore.dev> <376480.rc1929787821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376480#discussion_r1929856706
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastremap/default.nix b/pkgs/development/python-modules/fastremap/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "fastremap";
> +  version = "1.15.1";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "seung-lab";
> +    repo = "fastremap";
> +    rev = version;

Done.
