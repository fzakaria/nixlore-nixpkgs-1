From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] advantagescope: init at 3.2.0
Date: Thu, 14 Nov 2024 17:02:21 +0000
Message-ID: <294440.rc1842596585@nixpkgs.nixlore.dev>
In-Reply-To: <294440.patch.7703fcfa5fb3@nixpkgs.nixlore.dev>
References: <294440@nixpkgs.nixlore.dev> <294440.patch.7703fcfa5fb3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294440#discussion_r1842596585
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ad/advantagescope/package.nix b/pkgs/by-name/ad/advantagescope/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Robot telemetry viewer for FIRST Robotics Competition teams";
> +    homepage = "https://github.com/Mechanical-Advantage/AdvantageScope";
> +    license = licenses.mit;
> +    mainProgram = "advantagescope";
> +    platforms = [ "x86_64-linux" "aarch64-linux" ];
> +    maintainers = with maintainers; [ max-niederman ];

```suggestion
    maintainers = with maintainers; [ max-niederman ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
```
Edit: actually I think this is done automatically.
