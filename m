From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nnd: init at 0.19
Date: Sat, 10 May 2025 12:18:38 +0000
Message-ID: <405806.rc2083129610@nixpkgs.nixlore.dev>
In-Reply-To: <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
References: <405806@nixpkgs.nixlore.dev> <405806.patch.e3352ec0b8ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405806#discussion_r2083129610
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nn/nnd/package.nix b/pkgs/by-name/nn/nnd/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-Iwipxy0xKDyFLMmdB2FQve6DULX+46Pi9rOaK0bDTB0=";
> +
> +  meta = {
> +    description = "A debugger for Linux. Partially inspired by RemedyBG.";
> +    homepage = "https://github.com/al13n321/nnd/tree/main";
> +    license = with lib.licenses; asl20;
> +    maintainers = with lib.maintainers; [ sinjin2300 ];

```suggestion
    platforms = [ "x86_64-linux" ];
    maintainers = with lib.maintainers; [ sinjin2300 ];
```
