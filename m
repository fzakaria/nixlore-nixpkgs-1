From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gallery-dl: 1.28.3 -> 1.28.4, refactor
Date: Sun, 12 Jan 2025 17:20:21 +0000
Message-ID: <373237.rc1912496239@nixpkgs.nixlore.dev>
In-Reply-To: <373237.patch.7cb48f8223eb@nixpkgs.nixlore.dev>
References: <373237@nixpkgs.nixlore.dev> <373237.patch.7cb48f8223eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373237#discussion_r1912496239
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/gallery-dl/package.nix b/pkgs/by-name/ga/gallery-dl/package.nix
> @@ -1,21 +1,24 @@
> [...]
> +python3Packages.buildPythonApplication {
> +  inherit pname version;
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "mikf";
>      repo = "gallery-dl";
>      rev = "v${version}";

rev -> tag
