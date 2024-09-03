From: "cipher-clone" <cipher-clone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] passhole: init at 1.10.0
Date: Tue, 03 Sep 2024 18:32:31 +0000
Message-ID: <338373.rc1742501181@nixpkgs.nixlore.dev>
In-Reply-To: <338373.rc1740946158@nixpkgs.nixlore.dev>
References: <338373@nixpkgs.nixlore.dev> <338373.rc1740946158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338373#discussion_r1742501181
X-GitHub-Login: cipher-clone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passhole/package.nix b/pkgs/by-name/pa/passhole/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installPhase = ''
> +    mkdir $out
> +    cp -rv ${passhole}/bin $out
> +  '';
> +
> +  meta = with lib; {
> +    description = "A secure hole for your passwords (KeePass CLI)";
> +    homepage = "https://github.com/Evidlo/passhole";

Thanks for pointing these out. Added in https://github.com/NixOS/nixpkgs/commit/02ef20b162a1940641bc68fe8878eb5517691e62.
