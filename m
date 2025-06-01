From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/top-level/all-packages.nix: add cc & ccChooser
Date: Sun, 01 Jun 2025 19:51:02 +0000
Message-ID: <409851.rc2119505507@nixpkgs.nixlore.dev>
In-Reply-To: <409851.rc2118821139@nixpkgs.nixlore.dev>
References: <409851@nixpkgs.nixlore.dev> <409851.rc2118821139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409851#discussion_r2119505507
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8227,6 +8227,43 @@ with pkgs;
>      else
>        null;
>  
> +  # We can choose:

Not incomplete, copies what `libcCrossChooser` says:
https://github.com/NixOS/nixpkgs/blob/36f6e42e87783d06e01c4c28c8a40ca8f0fffcfc/pkgs/top-level/all-packages.nix#L8224-L8226
