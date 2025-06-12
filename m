From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add multiple GPIO related packages by @joan2937
Date: Thu, 12 Jun 2025 23:37:27 +0000
Message-ID: <352308.rc2143826768@nixpkgs.nixlore.dev>
In-Reply-To: <352308.patch.3397b0a70c8d@nixpkgs.nixlore.dev>
References: <352308@nixpkgs.nixlore.dev> <352308.patch.3397b0a70c8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352308#discussion_r2143826768
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piscope/package.nix b/pkgs/by-name/pi/piscope/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +    install -D -m 0644 piscope.glade $out/share/piscope/piscope.glade
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "http://abyz.me.uk/rpi/pigpio/piscope.html";
> +    description = "A logic analyser (digital waveform viewer) for the Raspberry";

```suggestion
    description = "Logic analyser (digital waveform viewer) for the Raspberry";
```
https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
