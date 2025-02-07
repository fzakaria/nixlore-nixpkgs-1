From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add Thinkpad NXP1001 NFC support using libnfc-nci and PC/SC
Date: Fri, 07 Feb 2025 13:07:08 +0000
Message-ID: <379118.rc1946499393@nixpkgs.nixlore.dev>
In-Reply-To: <379118.patch.0d67f93d7ea0@nixpkgs.nixlore.dev>
References: <379118@nixpkgs.nixlore.dev> <379118.patch.0d67f93d7ea0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379118#discussion_r1946499393
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libnfc-nci/package.nix b/pkgs/by-name/li/libnfc-nci/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rm -rf $out/etc
> +  '';
> +
> +  meta = with lib; {
> +    description = "Linux NFC stack for NCI based NXP NFC Controllers";
> +    homepage = "https://github.com/NXPNFCLinux/linux_libnfc-nci";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ stargate01 ];

```suggestion
    maintainers = with lib.maintainers; [ stargate01 ];
```
