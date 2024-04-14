From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-infra jitsi prep
Date: Sun, 14 Apr 2024 19:39:30 +0000
Message-ID: <297809.rc1564892014@nixpkgs.nixlore.dev>
In-Reply-To: <297809.patch.417ba422be25@nixpkgs.nixlore.dev>
References: <297809@nixpkgs.nixlore.dev> <297809.patch.417ba422be25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297809#discussion_r1564892014
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ji/jitsi-prosody-plugins/package.nix b/pkgs/by-name/ji/jitsi-prosody-plugins/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    rm LICENSE README.md */README*.md
> +    rm -r images */docs
> +    cp -r * $out/
> +
> +    runHook postInstall
> +  '';
> +
> +  # nothing todo here

typo: to do

(And it would be more useful to document _why_ - which is because it's all just Lua scripts.)
