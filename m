From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add keyboardio keyboard support
Date: Sat, 27 Dec 2025 23:47:08 +0000
Message-ID: <344905.rc2649384535@nixpkgs.nixlore.dev>
In-Reply-To: <344905.patch.0dd70b8b6e72@nixpkgs.nixlore.dev>
References: <344905@nixpkgs.nixlore.dev> <344905.patch.0dd70b8b6e72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344905#discussion_r2649384535
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keyboardio-udev-rules/package.nix b/pkgs/by-name/ke/keyboardio-udev-rules/package.nix
> @@ -0,0 +1,24 @@
> [...]
> +    install -Dpm644 $src $out/lib/udev/rules.d/50-keyboardio.rules
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/keyboardio/Chrysalis/";
> +    description = "udev rules that give the user permission to communicate with Keyboardio keyboards";
> +    platforms = platforms.linux;
> +    license = "unknown";

Even though you got the information from the keyboardio repo, the source for this package is entirely within nixpkgs, so the license is MIT
