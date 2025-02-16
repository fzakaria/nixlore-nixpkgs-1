From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] e-imzo: init at 4.64
Date: Sun, 16 Feb 2025 15:27:21 +0000
Message-ID: <381582.rc1957352150@nixpkgs.nixlore.dev>
In-Reply-To: <381582.rc1957233176@nixpkgs.nixlore.dev>
References: <381582@nixpkgs.nixlore.dev> <381582.rc1957233176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381582#discussion_r1957352150
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/e-/e-imzo/package.nix b/pkgs/by-name/e-/e-imzo/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +          shift
> +          ;;
> +        -*|--*)
> +          echo "Unknown option or parameter: $1"
> +          exit 1
> +          ;;
> +        *)
> +          POSITIONAL_ARGS+=("$1")

Yeah, but the thing is, you're not doing anything else with it. You should append it to the Java command.
