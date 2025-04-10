From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Thu, 10 Apr 2025 06:40:11 +0000
Message-ID: <396039.rc2036615208@nixpkgs.nixlore.dev>
In-Reply-To: <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev> <396039.patch.6dd4a9ff9eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#discussion_r2036615208
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  name = "bezier";
> +  version = "2024.6.20";
> +  src = fetchFromGitHub {
> +    owner = "dhermes";
> +    repo = "bezier";
> +    tag = version;
> +    hash = "sha256-TH3x6K5S3uV/K/5e+TXCSiJsyJE0tZ+8ZLc+i/x/fV8=";
> +  };

```suggestion
  };
  pyproject = true;
```
I don't think that's the default (yet), and it [is recommended to be set to true](https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters) if possible.
