From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tidal-hifi: 5.18.0 -> 5.18.1
Date: Sun, 30 Mar 2025 02:26:01 +0000
Message-ID: <394484.rc2020049124@nixpkgs.nixlore.dev>
In-Reply-To: <394484.patch.58c642faaf26@nixpkgs.nixlore.dev>
References: <394484@nixpkgs.nixlore.dev> <394484.patch.58c642faaf26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394484#discussion_r2020049124
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
> @@ -117,7 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
>      description = "Web version of Tidal running in electron with hifi support thanks to widevine";
>      homepage = "https://github.com/Mastermindzh/tidal-hifi";
>      license = lib.licenses.mit;
> -    maintainers = with lib.maintainers; [ qbit spikespaz ];
> +    maintainers = with lib.maintainers; [
> +      qbit
> +      spikespaz
> +      QF0xB

```suggestion
      qf0xb
