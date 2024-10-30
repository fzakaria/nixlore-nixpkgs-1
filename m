From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sblast: init at 0.7.0
Date: Wed, 30 Oct 2024 10:27:14 +0000
Message-ID: <343460.rc1822312239@nixpkgs.nixlore.dev>
In-Reply-To: <343460.r2404326871@nixpkgs.nixlore.dev>
References: <343460@nixpkgs.nixlore.dev> <343460.r2404326871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343460#discussion_r1822312239
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/blast-ugjka/package.nix b/pkgs/by-name/bl/blast-ugjka/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +    wrapProgram $out/bin/blast \
> +        --suffix PATH : ${lib.makeBinPath [ pulseaudio ]}
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = with lib; {
> +    description = "blast your linux audio to DLNA receivers";

```suggestion
    description = "Blast your Linux audio to DLNA receivers";
```
