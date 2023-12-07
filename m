From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polybar-pulseaudio-control: init at 3.1.1
Date: Thu, 07 Dec 2023 07:02:42 +0000
Message-ID: <272565.rc1418475582@nixpkgs.nixlore.dev>
In-Reply-To: <272565.patch.2e07fed5a92f@nixpkgs.nixlore.dev>
References: <272565@nixpkgs.nixlore.dev> <272565.patch.2e07fed5a92f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272565#discussion_r1418475582
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polybar-pulseaudio-control/package.nix b/pkgs/by-name/po/polybar-pulseaudio-control/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +      --prefix PATH : "${lib.makeBinPath [ bash coreutils gawk pulseaudio ]}"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    mainProgram = "pulseaudio-control";
> +    description = "Polybar module to control PulseAudio devices";

```suggestion
    description = "Polybar module to control PulseAudio devices, also known as Pavolume";
```

for the sake of discoverability
