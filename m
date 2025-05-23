From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwl: init module
Date: Fri, 23 May 2025 19:26:34 +0000
Message-ID: <403978.rc2105289131@nixpkgs.nixlore.dev>
In-Reply-To: <403978.patch.be1545fc17a6@nixpkgs.nixlore.dev>
References: <403978@nixpkgs.nixlore.dev> <403978.patch.be1545fc17a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403978#discussion_r2105289131
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
> @@ -331,6 +331,7 @@
>    ./programs/vivid.nix
>    ./programs/wavemon.nix
>    ./programs/wayland/cardboard.nix
> +  ./programs/wayland/dwl.nix

New modules should be mentioned in the release notes: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md#new-modules-sec-release-2511-new-modules
