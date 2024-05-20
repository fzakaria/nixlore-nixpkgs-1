From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tg-archive: init at 1.1.3
Date: Mon, 20 May 2024 21:26:53 +0000
Message-ID: <303121.rc1607308304@nixpkgs.nixlore.dev>
In-Reply-To: <303121.rc1607197932@nixpkgs.nixlore.dev>
References: <303121@nixpkgs.nixlore.dev> <303121.rc1607197932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303121#discussion_r1607308304
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tg/tg-archive/package.nix b/pkgs/by-name/tg/tg-archive/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "tg-archive";
> +  version = "1.1.3";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "knadh";
> +    repo = pname;

Fixed and amended 👍
