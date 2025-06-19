From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] illuminanced: init at 1.0.2
Date: Thu, 19 Jun 2025 10:47:28 +0000
Message-ID: <416655.rc2156708624@nixpkgs.nixlore.dev>
In-Reply-To: <416655.patch.5e3c0b8ab39f@nixpkgs.nixlore.dev>
References: <416655@nixpkgs.nixlore.dev> <416655.patch.5e3c0b8ab39f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416655#discussion_r2156708624
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/il/illuminanced/package.nix b/pkgs/by-name/il/illuminanced/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "illuminanced";
> +  version = "1.0.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "mikhail-m1";
> +    repo = "illuminanced";
> +    tag = "${finalAttrs.version}";
> +    sha256 = "sha256-ZEVma0uj9rsWB+vfUL7w3dHxI/ppBCG23TirGE+RREk=";

```suggestion
    hash = "sha256-ZEVma0uj9rsWB+vfUL7w3dHxI/ppBCG23TirGE+RREk=";
```

I remembered these were suggested by someone???
