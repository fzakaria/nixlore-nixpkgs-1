From: "Maxwell-lt" <Maxwell-lt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outfox: init at 0.5.0-pre042
Date: Mon, 01 Jan 2024 20:27:07 +0000
Message-ID: <277255.rc1439080972@nixpkgs.nixlore.dev>
In-Reply-To: <277255.rc1439080122@nixpkgs.nixlore.dev>
References: <277255@nixpkgs.nixlore.dev> <277255.rc1439080122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277255#discussion_r1439080972
X-GitHub-Login: Maxwell-lt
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

There appears to exist no license for Outfox currently, so I asked on their Discord and got a response from one of the developers that patching (specifically applying patchelf) and redistributing their releases is okay. If we need a more concrete license, that developer offered to throw together a EULA allowing this use if necessary.
