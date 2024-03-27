From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flye: init at 2.9.3
Date: Wed, 27 Mar 2024 11:43:33 +0000
Message-ID: <299431.rc1540952167@nixpkgs.nixlore.dev>
In-Reply-To: <299431.patch.a238397911a7@nixpkgs.nixlore.dev>
References: <299431@nixpkgs.nixlore.dev> <299431.patch.a238397911a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299431#discussion_r1540952167
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    repo = "flye";
> +    rev = version;
> +    hash = "sha256-IALqtIPmvDYoH4w/tk2WB/P/pAcKXxgnsu9PFp+wIes=";
> +  };
> +
> +  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
> +  propagatedBuildInputs = [ coreutils ];
> +  buildInputs = [

```suggestion
  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
  
  propagatedBuildInputs = [ coreutils ];
  
  buildInputs = [
```
