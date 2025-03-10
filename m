From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: hotfix to current commit
Date: Mon, 10 Mar 2025 10:49:24 +0000
Message-ID: <387114.rc1987044738@nixpkgs.nixlore.dev>
In-Reply-To: <387114.rc1987030865@nixpkgs.nixlore.dev>
References: <387114@nixpkgs.nixlore.dev> <387114.rc1987030865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387114#discussion_r1987044738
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

Or probably will want https://github.com/GSConnect/gnome-shell-extension-gsconnect/commit/7c387edc71cf7461641d228c455a0bff9ec3202e, since that includes extra validation.
