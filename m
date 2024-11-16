From: "qubitnano" <qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] unifi: 8.5.6 -> 8.6.9
Date: Sat, 16 Nov 2024 04:59:31 +0000
Message-ID: <355103.rc1844909244@nixpkgs.nixlore.dev>
In-Reply-To: <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
References: <355103@nixpkgs.nixlore.dev> <355103.patch.0fcf5c1a61eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355103#discussion_r1844909244
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unifi/package.nix b/pkgs/by-name/un/unifi/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    description = "Controller for Ubiquiti UniFi access points";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode ];
> +    license = licenses.unfree;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [
> +      globin
> +      patryk27
> +    ];

```suggestion
  meta = {
    homepage = "http://www.ubnt.com/";
    description = "Controller for Ubiquiti UniFi access points";
    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
    license = lib.licenses.unfree;
    platforms = lib.platforms.unix;
    maintainers = with lib.maintainers; [
      globin
      patryk27
    ];
```
