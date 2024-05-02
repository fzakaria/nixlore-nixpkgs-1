From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eyewitness: init at 20230525.1
Date: Thu, 02 May 2024 15:01:24 +0000
Message-ID: <308431.rc1587800145@nixpkgs.nixlore.dev>
In-Reply-To: <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
References: <308431@nixpkgs.nixlore.dev> <308431.patch.9b34b3f7379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308431#discussion_r1587800145
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ey/eyewitness/package.nix b/pkgs/by-name/ey/eyewitness/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    repo = "EyeWitness";
> +    rev = "v${version}";
> +    hash = "sha256-nSPpPbwqagc5EadQ4AHgLhjQ0kDjmbdcwE/PL5FDL4I=";
> +  };
> +
> +  buildsystems = with python311Packages; [ setuptools ];
> +
> +  dependencies = with python311Packages; [

```suggestion
  buildsystems = with python3Packages; [ setuptools ];

  dependencies = with python3Packages; [
```
Unless absolutely required, python3 should be used
