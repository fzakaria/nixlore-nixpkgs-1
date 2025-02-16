From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] incus.ui: 0.7 -> incus-0.14.6, rename to incus-ui-canonical
Date: Sun, 16 Feb 2025 12:44:55 +0000
Message-ID: <382440.rc1957317746@nixpkgs.nixlore.dev>
In-Reply-To: <382440.patch.ad53a8451f80@nixpkgs.nixlore.dev>
References: <382440@nixpkgs.nixlore.dev> <382440.patch.ad53a8451f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382440#discussion_r1957317746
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

If this is a fork now, why do we still need to use the zabbly repo to change names? Is the use of the zabbly repo still necessary?
