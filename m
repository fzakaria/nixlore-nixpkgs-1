From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flake8-builtins: init at 2.3.0
Date: Sun, 01 Dec 2024 10:17:09 +0000
Message-ID: <300097.rc1864812086@nixpkgs.nixlore.dev>
In-Reply-To: <300097.patch.bf7f13012bde@nixpkgs.nixlore.dev>
References: <300097@nixpkgs.nixlore.dev> <300097.patch.bf7f13012bde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300097#discussion_r1864812086
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flake8-builtins/default.nix b/pkgs/development/python-modules/flake8-builtins/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "gforcada";
> +    repo = pname;
> +    rev = "refs/tags/${version}";
> +    hash = "sha256-0xDUwMqhuLQ6HVSbY2TnPn479V/8K8xFjQCaQQ51Cgs=";
> +  };
> +
> +  nativeBuildInputs = [

```suggestion
  build-system = [
```
