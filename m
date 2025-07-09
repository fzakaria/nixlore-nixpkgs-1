From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] peertube: 7.0.1 -> 7.2.1
Date: Wed, 09 Jul 2025 18:11:09 +0000
Message-ID: <397648.rc2195689049@nixpkgs.nixlore.dev>
In-Reply-To: <397648.rc2129946793@nixpkgs.nixlore.dev>
References: <397648@nixpkgs.nixlore.dev> <397648.rc2129946793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397648#discussion_r2195689049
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

Have ask here : https://github.com/Chocobozzz/PeerTube/issues/7148
Also im try to minimize workaround.

Best Regards
