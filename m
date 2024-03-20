From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Wed, 20 Mar 2024 07:01:59 +0000
Message-ID: <297212.rc1531585758@nixpkgs.nixlore.dev>
In-Reply-To: <297212.rc1531048482@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev> <297212.rc1531048482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#discussion_r1531585758
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh b/pkgs/by-name/au/autoAddDriverRunpathHook/auto-add-driver-runpath-hook.sh
> @@ -0,0 +1,34 @@
> [...]
> +        echo "autoAddDriverRunpathHook: patching $f"
> +        addDriverRunpath "$f"
> +      elif (( "${NIX_DEBUG:-0}" >= 1 )) ; then
> +        echo "autoAddDriverRunpathHook: skipping a statically-linked ELF file $f"
> +      fi
> +    fi
> +  done
> +)

Rebased on top of the refactor, no longer relevant
