From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxPackages.ena: 2.12.0 -> 2.12.3; general maintenance
Date: Sat, 20 Jul 2024 10:50:32 +0000
Message-ID: <313941.rc1685375127@nixpkgs.nixlore.dev>
In-Reply-To: <313941.patch.7ece6d213ef2@nixpkgs.nixlore.dev>
References: <313941@nixpkgs.nixlore.dev> <313941.patch.7ece6d213ef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313941#discussion_r1685375127
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
> @@ -47,7 +50,10 @@ stdenv.mkDerivation rec {
>      description = "Amazon Elastic Network Adapter (ENA) driver for Linux";
>      homepage = "https://github.com/amzn/amzn-drivers";
>      license = licenses.gpl2Only;
> -    maintainers = with maintainers; [ eelco sielicki ];
> +    maintainers = with maintainers; [
> +      eelco
> +      sielicki

Arianvp agreed:

```suggestion
      sielicki
      arianvp
```
