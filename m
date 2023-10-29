From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Sun, 29 Oct 2023 18:43:16 +0000
Message-ID: <264172.rc1375493120@nixpkgs.nixlore.dev>
In-Reply-To: <264172.patch.5954b622091b@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev> <264172.patch.5954b622091b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#discussion_r1375493120
X-GitHub-Login: totoroot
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

We should try to support macOS as well, but IMO we can target this later on.
[Version 2.10.1](https://github.com/OCSInventory-NG/UnixAgent/releases/tag/v2.10.1-MAC) should work fine on macOS as well, but for me, it's okay to get it out the door for Linux first.
