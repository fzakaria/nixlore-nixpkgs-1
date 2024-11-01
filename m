From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Fri, 01 Nov 2024 15:09:46 +0000
Message-ID: <267064.rc1825934395@nixpkgs.nixlore.dev>
In-Reply-To: <267064.r2410260794@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.r2410260794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1825934395
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitbox/default.nix b/pkgs/applications/blockchains/bitbox/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "Companion app for the BitBox02 hardware wallet";
> +    homepage = "https://bitbox.swiss/app/";
> +    license = licenses.asl20;
> +    mainProgram = "bitbox";
> +    maintainers = [ maintainers.tensor5 ];

```suggestion
  meta = {
    description = "Companion app for the BitBox02 hardware wallet";
    homepage = "https://bitbox.swiss/app/";
    license = lib.licenses.asl20;
    mainProgram = "bitbox";
    maintainers = [ lib.maintainers.tensor5 ];
```
