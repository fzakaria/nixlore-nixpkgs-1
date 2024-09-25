From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reader: init at 0.4.5
Date: Wed, 25 Sep 2024 19:34:15 +0000
Message-ID: <344489.rc1775896515@nixpkgs.nixlore.dev>
In-Reply-To: <344489.patch.55b2896c69eb@nixpkgs.nixlore.dev>
References: <344489@nixpkgs.nixlore.dev> <344489.patch.55b2896c69eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344489#discussion_r1775896515
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reader/package.nix b/pkgs/by-name/re/reader/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +      changelog = "https://github.com/mrusme/reader/releases";
> +      license = lib.licenses.gpl3;
> +      maintainers = with lib.maintainers; [ theobori ];
> +      mainProgram = "reader";
> +    };
> +  };
> +in
> +buildGoModule finalAttrs

```suggestion
self
```
