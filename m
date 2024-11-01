From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benthos: 4.27.0 -> 4.39.0
Date: Fri, 01 Nov 2024 14:55:44 +0000
Message-ID: <348980.rc1825917987@nixpkgs.nixlore.dev>
In-Reply-To: <348980.patch.0824dcd654c9@nixpkgs.nixlore.dev>
References: <348980@nixpkgs.nixlore.dev> <348980.patch.0824dcd654c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348980#discussion_r1825917987
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/benthos/default.nix b/pkgs/development/tools/benthos/default.nix
> @@ -27,14 +28,14 @@ buildGoModule rec {
> [...]
> -    "-X github.com/benthosdev/benthos/v4/internal/cli.Version=${version}"
> +    "-X github.com/redpanda-data/benthos/v4/internal/cli.Version=${version}"
>    ];
>  
>    meta = with lib; {
>      description = "Fancy stream processing made operationally mundane";
>      mainProgram = "benthos";
>      homepage = "https://www.benthos.dev";

```suggestion
    homepage = "https://docs.redpanda.com/redpanda-connect/about/";
```
Previous value was a redirect.
