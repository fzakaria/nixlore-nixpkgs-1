From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peertube: 7.0.1 -> 7.2.1
Date: Thu, 26 Jun 2025 15:49:24 +0000
Message-ID: <397648.rc2169382998@nixpkgs.nixlore.dev>
In-Reply-To: <397648.rc2129946793@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev> <397648.rc2129946793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648#discussion_r2169382998
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/peertube/package.nix b/pkgs/by-name/pe/peertube/package.nix
> @@ -106,6 +106,42 @@ stdenv.mkDerivation rec {
> [...]
> +          ln -s "../../../../../../sass/sass.js" "$sass_bin"
> +          ;;
> +        "node_modules/@vitejs/plugin-basic-ssl/node_modules/vite/node_modules/.bin/sass")
> +          ln -s "../../../../../../sass/sass.js" "$sass_bin"
> +          ;;
> +      esac
> +    fi
> +    done

Hi,

I clarified that this one doesn't work as is.
As I said, this is a workaround.
This is also why I asked for a PR review to get other opinions on possible solutions.

Best Regards
