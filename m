From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Mon, 01 Jan 2024 20:18:43 +0000
Message-ID: <277255.rc1439080122@nixpkgs.nixlore.dev>
In-Reply-To: <277255.patch.2fd5b9fd837a@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev> <277255.patch.2fd5b9fd837a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#discussion_r1439080122
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ou/outfox/package.nix b/pkgs/by-name/ou/outfox/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    ln -s $out/opt/OutFox/OutFox $out/bin/OutFox
> +  '';
> +
> +  meta = with lib; {
> +    description = "A rhythm game engine forked from StepMania";
> +    homepage = "https://projectoutfox.com";
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    license = licenses.unfreeRedistributable;

Where did you take this from?
