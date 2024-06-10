From: "Tochiaha" <Tochiaha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Mon, 10 Jun 2024 18:54:11 +0000
Message-ID: <308431.rc1633699019@nixpkgs.nixlore.dev>
In-Reply-To: <308431.rc1632974010@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.rc1632974010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1633699019
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +, geckodriver
> +, makeWrapper
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "eye-witness";
> +  version = "20230525.1";
> +  pyproject = false;

Done. Thank you!
