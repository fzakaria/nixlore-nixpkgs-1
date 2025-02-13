From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Thu, 13 Feb 2025 03:46:39 +0000
Message-ID: <381582.rc1953761269@nixpkgs.nixlore.dev>
In-Reply-To: <381582.rc1953749507@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.rc1953749507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1953761269
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +        *)
> +          POSITIONAL_ARGS+=("$1") # save positional arg
> +          shift # past argument
> +          ;;
> +      esac
> +    done
> +
> +    # Start the damned server depending on args

I'm terribly sorry for that, I was little emotional by that time, I removed.
