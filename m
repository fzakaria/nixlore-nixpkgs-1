From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocsinventory-agent: init at 2.10.1
Date: Sun, 29 Oct 2023 19:50:24 +0000
Message-ID: <264172.rc1375502125@nixpkgs.nixlore.dev>
In-Reply-To: <264172.rc1375493120@nixpkgs.nixlore.dev>
References: <264172@nixpkgs.nixlore.dev> <264172.rc1375493120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264172#discussion_r1375502125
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

Yes we should add Darwin support for this package.

However I don't own any macOS workstations to test the `ocsinventory-agent` package, and to create the `Mac::SysProfile` perl dependency package.
