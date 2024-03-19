From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoAddDriverRunpathHook: init
Date: Tue, 19 Mar 2024 20:34:13 +0000
Message-ID: <297212.rc1531069951@nixpkgs.nixlore.dev>
In-Reply-To: <297212.rc1531048482@nixpkgs.nixlore.dev>
References: <297212@nixpkgs.nixlore.dev> <297212.rc1531048482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297212#discussion_r1531069951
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

Just copied the existing hook. But that is weird.

I'll convert this to curly braces, test, and push if successful
