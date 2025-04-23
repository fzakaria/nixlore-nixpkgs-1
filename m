From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ngtcp2: add meta.changelog, modernize
Date: Wed, 23 Apr 2025 19:12:17 +0000
Message-ID: <400623.rc2056735289@nixpkgs.nixlore.dev>
In-Reply-To: <400623.rc2056704380@nixpkgs.nixlore.dev>
References: <400623@nixpkgs.nixlore.dev> <400623.rc2056704380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400623#discussion_r2056735289
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ngtcp2/default.nix b/pkgs/development/libraries/ngtcp2/default.nix
> @@ -48,11 +48,12 @@ stdenv.mkDerivation rec {
> [...]
> -  meta = with lib; {
> +  meta = {
>      homepage = "https://github.com/ngtcp2/ngtcp2";
> -    description = "ngtcp2 project is an effort to implement QUIC protocol which is now being discussed in IETF QUICWG for its standardization";
> -    license = licenses.mit;
> -    platforms = platforms.unix;
> -    maintainers = with maintainers; [ izorkin ];
> +    changelog = "https://github.com/ngtcp2/ngtcp2/releases/tag/${finalAttrs.src.tag}";

I think this only applies to python packages (see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/up/update-python-libraries/update-python-libraries.py#L506)
