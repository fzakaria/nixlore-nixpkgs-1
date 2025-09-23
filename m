From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] satochip-utils: init at 0.4.0-beta
Date: Tue, 23 Sep 2025 12:27:39 +0000
Message-ID: <402608.rc2372156324@nixpkgs.nixlore.dev>
In-Reply-To: <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
References: <402608@nixpkgs.nixlore.dev> <402608.patch.d9b65240445b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402608#discussion_r2372156324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/satochip-utils/package.nix b/pkgs/by-name/sa/satochip-utils/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    mkdir -p $out/bin
> +    makeWrapper ${python3}/bin/python $out/bin/satochip-utils \
> +      --set PYTHONPATH "$out/lib/satochip-utils:$PYTHONPATH" \
> +      --add-flags "-m satochip_utils"
> +  '';
> +
> +  meta = {
> +    changelog = "https://github.com/Toporin/Satochip-Utils/blob/master/CHANGELOG.md";

That's not updated.
