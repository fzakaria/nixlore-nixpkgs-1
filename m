From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 14:16:58 +0000
Message-ID: <382440.rc1957337163@nixpkgs.nixlore.dev>
In-Reply-To: <382440.rc1957317746@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev> <382440.rc1957317746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#discussion_r1957337163
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/incus/ui.nix b/pkgs/by-name/in/incus/ui.nix
> @@ -12,32 +12,28 @@
> [...]
>    };
>  
>    patchPhase = ''
> -    for p in $zabbly/patches/ui-canonical*patch; do
> -      echo "applying patch $p"
> -      git apply -p1 "$p"
> -    done
>      sed -i -f "$zabbly/patches/ui-canonical-renames.sed" src/*/*.ts* src/*/*/*.ts* src/*/*/*/*.ts*

Thanks for the info. I've asked stgraber about this but we can leave it as is for now.
