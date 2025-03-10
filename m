From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: hotfix to current commit
Date: Mon, 10 Mar 2025 10:40:20 +0000
Message-ID: <387114.rc1987030865@nixpkgs.nixlore.dev>
In-Reply-To: <387114.patch.6d03560e7db5@nixpkgs.nixlore.dev>
References: <387114@nixpkgs.nixlore.dev> <387114.patch.6d03560e7db5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387114#discussion_r1987030865
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
> @@ -22,15 +22,15 @@
> [...]
> +  version = "4889447";
>  
>    outputs = [ "out" "installedTests" ];
>  
>    src = fetchFromGitHub {
>      owner = "GSConnect";
>      repo = "gnome-shell-extension-gsconnect";
>      rev = "v${version}";

Please use full commit id `48894474e9af5375731c2e63c64c4c464890b30a` as the rev. Otherwise, there might be a collision in the future.
