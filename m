From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordvpn: init at 5.2.0
Date: Sat, 12 Jul 2025 20:08:11 +0000
Message-ID: <406725.rc2202900990@nixpkgs.nixlore.dev>
In-Reply-To: <406725.rc2182365400@nixpkgs.nixlore.dev>
References: <406725@nixpkgs.nixlore.dev> <406725.rc2182365400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406725#discussion_r2202900990
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
> @@ -0,0 +1,200 @@
> [...]
> +let
> +  patchedPkgs =
> +    let
> +      baseURL = "https://github.com/Tunnelblick/Tunnelblick/raw/master/third_party/sources/openvpn";
> +    in
> +    appendOverlays [
> +      (final: prev: {
> +        # Nordvpn uses a patched openvpn in order to perform xor obfuscation

I fixed the concern of "outdated urls" by storing the patches locally.
