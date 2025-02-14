From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containeryard: init at 0.3.12
Date: Fri, 14 Feb 2025 23:08:49 +0000
Message-ID: <371544.rc1956827214@nixpkgs.nixlore.dev>
In-Reply-To: <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
References: <371544@nixpkgs.nixlore.dev> <371544.patch.f9e63804f2a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371544#discussion_r1956827214
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/containeryard/package.nix b/pkgs/by-name/co/containeryard/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "ContainerYard is a declarative, reproducible, and reusable decentralized approach for defining containers. Think Nix flakes meets Containerfiles (aka Dockerfiles).";
> +    homepage = "https://github.com/mcmah309/containeryard";
> +    changelog = "https://github.com/mcmah309/containeryard/releases/tag/v${version}";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mcmah309 ];

```suggestion
    maintainers = with maintainers; [ mcmah309 ];
    mainProgram = "yard";
```
