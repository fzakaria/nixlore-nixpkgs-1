From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playdate-sdk: init at 3.1.0
Date: Sun, 17 Nov 2024 16:02:41 +0000
Message-ID: <320806.rc1845504764@nixpkgs.nixlore.dev>
In-Reply-To: <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
References: <320806@nixpkgs.nixlore.dev> <320806.patch.cd7e23422b24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320806#discussion_r1845504764
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
> @@ -0,0 +1,86 @@
> [...]
> +  ];
> +
> +  meta = {
> +    description = "PlayDate SDK";
> +    homepage = "https://play.date";
> +    license = lib.licenses.unfree;
> +    maintainers = with lib.maintainers; [ atomicptr ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```
