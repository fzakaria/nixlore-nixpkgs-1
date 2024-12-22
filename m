From: "steeleduncan" <steeleduncan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyuga: init at 1.0.0
Date: Sun, 22 Dec 2024 22:16:34 +0000
Message-ID: <367448.rc1895075682@nixpkgs.nixlore.dev>
In-Reply-To: <367448.patch.83f3850eec61@nixpkgs.nixlore.dev>
References: <367448@nixpkgs.nixlore.dev> <367448.patch.83f3850eec61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367448#discussion_r1895075682
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyuga/package.nix b/pkgs/by-name/hy/hyuga/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pyproject = true;
> +
> +  build-system = [ python3Packages.poetry-core ];
> +
> +  src = fetchFromGitHub {
> +    owner = "sakuraiyuta";
> +    repo = "hyuga";
> +    rev = "refs/tags/${version}";

`tag = ...`
