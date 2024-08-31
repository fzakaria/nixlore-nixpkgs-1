From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update yeswiki package, add maintainers and metas
Date: Sat, 31 Aug 2024 14:43:09 +0000
Message-ID: <337419.rc1739740677@nixpkgs.nixlore.dev>
In-Reply-To: <337419.patch.1963a58721fc@nixpkgs.nixlore.dev>
References: <337419@nixpkgs.nixlore.dev> <337419.patch.1963a58721fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337419#discussion_r1739740677
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ye/yeswiki/package.nix b/pkgs/by-name/ye/yeswiki/package.nix
> @@ -1,27 +1,52 @@
> [...]
> +    license = licenses.agpl3Plus;
> +    homepage = "https://www.yeswiki.net";
> +    maintainers = with maintainers; [
> +      ppom
> +      mrflos
> +    ];
> +    platforms = platforms.all;
> +  };

```suggestion
  meta = {
    description = "Publish, edit and share your content with a user-friendly tool for building collaborative platforms";
    license = lib.licenses.agpl3Plus;
    homepage = "https://www.yeswiki.net";
    maintainers = with lib.maintainers; [
      ppom
      mrflos
    ];
    platforms = lib.platforms.all;
  };
```
