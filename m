From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.moveline-nvim: fix darwin support
Date: Sun, 12 Jan 2025 22:24:22 +0000
Message-ID: <373298.rc1912551913@nixpkgs.nixlore.dev>
In-Reply-To: <373298.rc1912548274@nixpkgs.nixlore.dev>
References: <373298@nixpkgs.nixlore.dev> <373298.rc1912548274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373298#discussion_r1912551913
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/moveline-nvim/default.nix
> @@ -32,18 +33,19 @@ vimUtils.buildVimPlugin {
>  
>    preInstall = ''

https://github.com/user-attachments/assets/a586f88e-ce5b-4282-bb3a-0308c03e2785
vs
https://github.com/user-attachments/assets/c7e35e79-ecf3-46a1-ac81-59009e3d20e1
