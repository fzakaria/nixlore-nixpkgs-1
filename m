From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lexical: init at 0.5.2
Date: Tue, 02 Apr 2024 02:17:33 +0000
Message-ID: <300802.rc1547056887@nixpkgs.nixlore.dev>
In-Reply-To: <300802.patch.086be0c0aebf@nixpkgs.nixlore.dev>
References: <300802@nixpkgs.nixlore.dev> <300802.patch.086be0c0aebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300802#discussion_r1547056887
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/lexical/package.nix b/pkgs/by-name/le/lexical/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-HWqwJ7PAz80bm6YeDG84hLWPE11n06K98GOyeDQWZWU=";
> +  };
> +
> +  mixFodDeps = beamPackages.fetchMixDeps {
> +    inherit pname version src;
> +
> +    sha256 = "sha256-G0mT+rvXZWLJIMfrhxq3TXt26wDImayu44wGEYJ+3CE=";

```suggestion
    hash = "sha256-G0mT+rvXZWLJIMfrhxq3TXt26wDImayu44wGEYJ+3CE=";
```
