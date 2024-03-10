From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] everest-mons: init at 2.0.0
Date: Sun, 10 Mar 2024 17:27:58 +0000
Message-ID: <294416.rc1518903786@nixpkgs.nixlore.dev>
In-Reply-To: <294416@nixpkgs.nixlore.dev>
References: <294416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294416#discussion_r1518903786
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/celeste/mons/default.nix b/pkgs/tools/games/celeste/mons/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  src = fetchPypi {
> +    inherit version;
> +    pname = "mons";
> +    sha256 = "sha256-E1yBTwZ4T2C3sXoLGz0kAcvas0q8tO6Aaiz3SHrT4ZE=";
> +  };
> +
> +  build-system = [ setuptools-scm ];
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
