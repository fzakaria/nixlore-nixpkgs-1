From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logica: init at 1.3.14159265358
Date: Thu, 16 Jul 2026 21:18:27 +0000
Message-ID: <378389.rc3598989968@nixpkgs.nixlore.dev>
In-Reply-To: <378389.rc3598954335@nixpkgs.nixlore.dev>
References: <378389@nixpkgs.nixlore.dev> <378389.rc3598954335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378389#discussion_r3598989968
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/logica/default.nix b/pkgs/development/python-modules/logica/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  ipython,
> +  pandas,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "logica";
> +  # Build from main, as the last official release
> +  # 1.3.1415926535897 is 10 months and 146 commits behind

this roughly matches version published on pypi, we could switch to using pypi and not worry about tracking gitcommits, @rskew asking upstream worth it
