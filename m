From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Mon, 10 Mar 2025 13:48:27 +0000
Message-ID: <388679.rc1987324729@nixpkgs.nixlore.dev>
In-Reply-To: <388679.patch.52b5b5d36076@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.patch.52b5b5d36076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1987324729
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13417,6 +13417,8 @@ with pkgs;
>      wmClass = "firefox-aurora";
>    };
>  
> +  waterfox = callPackage ../applications/networking/browsers/waterfox { };

Cant this be moved to `pkgs/by-name`?
