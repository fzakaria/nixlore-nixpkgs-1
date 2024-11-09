From: "Kek5chen" <Kek5chen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wings: format via nixfmt; bump to 2.3
Date: Sat, 09 Nov 2024 14:44:43 +0000
Message-ID: <354534.rc1835417715@nixpkgs.nixlore.dev>
In-Reply-To: <354534.rc1835363399@nixpkgs.nixlore.dev>
References: <354534@nixpkgs.nixlore.dev> <354534.rc1835363399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354534#discussion_r1835417715
X-GitHub-Login: Kek5chen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/wings/default.nix b/pkgs/applications/graphics/wings/default.nix
> @@ -41,15 +65,17 @@ stdenv.mkDerivation rec {
> [...]
>        -pa $out/lib/wings-${version}/ebin -run wings_start start_halt "$@"
>      EOF
> +
>      chmod +x $out/bin/wings
> +    runHook postInstall
>    '';
>  
>    meta = {

Not my personal preference. Actively used practice. I recommend you just try doing a `rg "with lib;"` and see where it's used. It's actively used on meta tags. It's kind of childish to just abandon a discussion with a dead-kill statement and closing as resolved. Definitely not going to interact with you any longer.
