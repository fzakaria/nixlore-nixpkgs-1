From: "amadaluzia" <amadaluzia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nicotine-plus: 3.3.7 -> 3.3.8; refactor to remove rec
Date: Sun, 02 Mar 2025 16:57:55 +0000
Message-ID: <384984.rc1976671626@nixpkgs.nixlore.dev>
In-Reply-To: <384984.rc1976665030@nixpkgs.nixlore.dev>
References: <384984@nixpkgs.nixlore.dev> <384984.rc1976665030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384984#discussion_r1976671626
X-GitHub-Login: amadaluzia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nicotine-plus/package.nix b/pkgs/by-name/ni/nicotine-plus/package.nix
> @@ -10,15 +10,19 @@
> [...]
> +in
> +python3Packages.buildPythonApplication {
> +  inherit pname version;
>    pyproject = true;
>    src = fetchFromGitHub {
>      owner = "nicotine-plus";
> -    repo = "nicotine-plus";
> +    repo = pname;

Fixed this.
