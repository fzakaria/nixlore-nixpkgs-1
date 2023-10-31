From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Tue, 31 Oct 2023 17:14:59 +0000
Message-ID: <264172.rc1377925627@nixpkgs.nixlore.dev>
In-Reply-To: <264172.rc1375493120@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev> <264172.rc1375493120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#discussion_r1377925627
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oc/ocsinventory-agent/package.nix b/pkgs/by-name/oc/ocsinventory-agent/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +    '';
> +    homepage = "https://ocsinventory-ng.org";
> +    changelog = "https://github.com/OCSInventory-NG/UnixAgent/releases/tag/v${version}";
> +    downloadPage = "https://github.com/OCSInventory-NG/UnixAgent/releases";
> +    license = licenses.gpl2;
> +    mainProgram = "ocsinventory-agent";
> +    maintainers = with maintainers; [ totoroot anthonyroussel ];
> +    platforms = platforms.linux;

Asked for help on [the #macos:nixos.org Matrix channel](https://matrix.to/#/!lheuhImcToQZYTQTuI:nixos.org/$c4rBW2gnR6bnsRwNgaR2HphnFvqmUHiZyHkyIrb2YKU?via=matrix.org&via=0upti.me&via=someonex.net)
