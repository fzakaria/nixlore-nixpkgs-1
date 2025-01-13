From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs-lib.formats.xml: init
Date: Mon, 13 Jan 2025 20:56:47 +0000
Message-ID: <342633.rc1913796653@nixpkgs.nixlore.dev>
In-Reply-To: <342633.rc1913759757@nixpkgs.nixlore.dev>
References: <342633@nixpkgs.nixlore.dev> <342633.rc1913759757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342633#discussion_r1913796653
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -577,4 +577,64 @@ rec {
> [...]
> +              ''
> +                python3 "$pythonGenPath" > $out
> +                xmllint $out > /dev/null
> +              ''
> +          ) { };
> +      }
> +    else
> +      throw "Unknown format: ${format}";

good idea. applied
