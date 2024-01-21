From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.18
Date: Sun, 21 Jan 2024 17:04:00 +0000
Message-ID: <281283.rc1460995788@nixpkgs.nixlore.dev>
In-Reply-To: <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
References: <281283@nixpkgs.nixlore.dev> <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281283#discussion_r1460995788
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  inherit pname version;
> +
> +  src = fetchFromGitHub {
> +    owner = "blueprint-freespeech";
> +    repo = pname;
> +    rev = "v${version}-release";
> +    sha256 = "sha256-QN2cxcYWGoszPdrWv+4FoTGNjQViK/OwxbBC6uoDhfA=";

```suggestion
    repo = "ricochet-refresh";
    rev = "v${finalAttrs.version}-release";
    hash = "sha256-QN2cxcYWGoszPdrWv+4FoTGNjQViK/OwxbBC6uoDhfA=";
```
