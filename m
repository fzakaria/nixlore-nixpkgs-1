From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: 3.7.1 -> 3.8.0
Date: Sun, 08 Sep 2024 21:18:49 +0000
Message-ID: <339705.rc1749361676@nixpkgs.nixlore.dev>
In-Reply-To: <339705.patch.657bb5c4244c@nixpkgs.nixlore.dev>
References: <339705@nixpkgs.nixlore.dev> <339705.patch.657bb5c4244c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339705#discussion_r1749361676
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -112,7 +116,7 @@ let
>        makeWrapper $out/share/spotube/spotube $out/bin/spotube \
>            "''${gappsWrapperArgs[@]}" \
>            --prefix LD_LIBRARY_PATH : $out/share/spotube/lib:${lib.makeLibraryPath [ mpv-unwrapped ]} \
> -          --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
> +          --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]} \

```suggestion
          --prefix PATH : ${lib.makeBinPath [ xdg-user-dirs ]}
```
