From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.genson: init at 1.3.0
Date: Fri, 17 Jan 2025 20:36:25 +0000
Message-ID: <335221.rc1920711087@nixpkgs.nixlore.dev>
In-Reply-To: <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
References: <335221@nixpkgs.nixlore.dev> <335221.patch.7f6ba9f71c47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335221#discussion_r1920711087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-4C25rC4/0p5ltShvcTV2LizYqYZTfAdbBvxfFRcwjjc=";
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  nativeCheckInputs = [
> +    coverage

```suggestion
```
please patch out that we need this
