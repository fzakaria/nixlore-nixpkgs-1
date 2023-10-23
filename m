From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-builder: support `x86_64-linux` on `aarch64`
Date: Mon, 23 Oct 2023 13:12:14 +0000
Message-ID: <262021.rc1368641943@nixpkgs.nixlore.dev>
In-Reply-To: <262021.rc1368480107@nixpkgs.nixlore.dev>
References: <262021@nixpkgs.nixlore.dev> <262021.rc1368480107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262021#discussion_r1368641943
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -234,14 +234,20 @@ impure-cmds // appleSourcePackages // chooseLibs // {
>            ] ++ modules;
>  
>            virtualisation.host = { inherit pkgs; };

Done 👍
