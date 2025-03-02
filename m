From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dco-check: init at 0.5.0
Date: Sun, 02 Mar 2025 14:54:42 +0000
Message-ID: <364039.rc1976646744@nixpkgs.nixlore.dev>
In-Reply-To: <364039.patch.a9a71e236410@nixpkgs.nixlore.dev>
References: <364039@nixpkgs.nixlore.dev> <364039.patch.a9a71e236410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364039#discussion_r1976646744
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dc/dco-check/package.nix b/pkgs/by-name/dc/dco-check/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +    owner = "christophebedard";
> +    repo = "dco-check";
> +    tag = version;
> +    hash = "sha256-ux844Hc1D1CcW6T1M3OYW02NWfU6yyWCimFHFLI4J4o=";
> +  };
> +
> +  build-system = with python3.pkgs; [ setuptools ];
> +  dependencies = with python3.pkgs; [

```suggestion
  checkInputs = with python3.pkgs; [
```
These seem to be used only for tests
