From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sarasa-term-nerdfont: init at 1.1.0
Date: Sun, 03 Nov 2024 12:24:20 +0000
Message-ID: <346943.rc1826970426@nixpkgs.nixlore.dev>
In-Reply-To: <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
References: <346943@nixpkgs.nixlore.dev> <346943.patch.64fafe6b4894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346943#discussion_r1826970426
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix b/pkgs/by-name/sa/sarasa-term-nerdfont/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    mkdir -p $out/share/fonts/truetype
> +    cp *.ttf $out/share/fonts/truetype
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Font based on Sarasa Term SC font.";

```suggestion
    description = "Font based on Sarasa Term SC font";
```
