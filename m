From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugin.fifc: init at 0.1.1
Date: Sun, 03 Mar 2024 11:14:16 +0000
Message-ID: <292987.rc1510241305@nixpkgs.nixlore.dev>
In-Reply-To: <292987.rc1510236757@nixpkgs.nixlore.dev>
References: <292987@nixpkgs.nixlore.dev> <292987.rc1510236757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292987#discussion_r1510241305
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
> @@ -28,6 +28,8 @@ lib.makeScope newScope (self: with self; {
>  
>    forgit = callPackage ./forgit.nix { };
>  
> +  fifc = callPackage ./fifc.nix { };

Of course, thank you for the prompt review.
