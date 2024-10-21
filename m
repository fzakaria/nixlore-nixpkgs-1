From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rime-ice: init at 2024.05.21
Date: Mon, 21 Oct 2024 03:58:14 +0000
Message-ID: <342933.rc1808072184@nixpkgs.nixlore.dev>
In-Reply-To: <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
References: <342933@nixpkgs.nixlore.dev> <342933.patch.92caa3d1a806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342933#discussion_r1808072184
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/rime-ice/package.nix b/pkgs/by-name/ri/rime-ice/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    rev = "2ea99c5e4f3afaa24ebef61d17ea097557ca36b3";
> +    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/rime-data
> +    rm -rf ./others
> +    cp -r ./* $out/share/rime-data

I find that [some] [people] rename `default.yaml` to `rime_ice_suggestion.yaml` in their packaged `rime-ice`.  What are the pros and cons of doing so?  Should we do the renaming in Nixpkgs?  cc @linyinfeng @xddxdd 

---

@linyinfeng @xddxdd Would you like to become maintainers of this package in Nixpkgs?

[some]: https://github.com/xddxdd/nur-packages/blob/32a5830f36dfc3e6be5fe2f3f233138aaec36177/pkgs/uncategorized/rime-ice/default.nix#L13C21-L13C45
[people]: https://github.com/linyinfeng/nur-packages/blob/4ca82a926f92e9a640714c2ee1be1cc3585e4bb2/pkgs/rime-packages/rime-ice/default.nix#L104
