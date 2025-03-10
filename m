From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] waterfox: init at 6.5.6
Date: Mon, 10 Mar 2025 15:46:48 +0000
Message-ID: <388679.rc1987567569@nixpkgs.nixlore.dev>
In-Reply-To: <388679.patch.52b5b5d36076@nixpkgs.nixlore.dev>
References: <388679@nixpkgs.nixlore.dev> <388679.patch.52b5b5d36076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388679#discussion_r1987567569
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13417,6 +13417,8 @@ with pkgs;
>      wmClass = "firefox-aurora";
>    };
>  
> +  waterfox = callPackage ../by-name/wa/waterfox { };

now that `waterfox` is within `pkgs/by-name`, you can remove this line
