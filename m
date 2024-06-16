From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elia: init at 1.9.0
Date: Sun, 16 Jun 2024 07:25:46 +0000
Message-ID: <317782.rc1641648404@nixpkgs.nixlore.dev>
In-Reply-To: <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
References: <317782@nixpkgs.nixlore.dev> <317782.patch.471d09298ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317782#discussion_r1641648404
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elia/package.nix b/pkgs/by-name/el/elia/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "darrenburns";
> +    repo = "elia";
> +    rev = version;
> +    hash = "sha256-hQe/0M58JfSC7t0hPVsN0rNeHQh1LUccj/CxR+1RbEw=";
> +  };
> +
> +  nativeBuildInputs = [ python3.pkgs.hatchling ];

```suggestion
  build-system = [ python3.pkgs.hatchling ];
```
