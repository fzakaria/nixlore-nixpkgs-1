From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treedome: init at 0.3.3
Date: Fri, 29 Dec 2023 16:01:39 +0000
Message-ID: <277459.rc1438316912@nixpkgs.nixlore.dev>
In-Reply-To: <277459.rc1438170091@nixpkgs.nixlore.dev>
References: <277459@nixpkgs.nixlore.dev> <277459.rc1438170091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277459#discussion_r1438316912
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14073,6 +14073,8 @@ with pkgs;
>  
>    tpm2-tools = callPackage ../tools/security/tpm2-tools { };
>  
> +  treedome = callPackage ../applications/misc/treedome { };

Move your default.nix file to pkgs/by-name/tr/treedome/package.nix.
Then you can simply delete this line on all-packages.nix.
