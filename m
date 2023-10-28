From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lanzaboote-tool: init at 0.3.0
Date: Sat, 28 Oct 2023 13:21:20 +0000
Message-ID: <263712.rc1375253966@nixpkgs.nixlore.dev>
In-Reply-To: <263712.rc1375238283@nixpkgs.nixlore.dev>
References: <263712@nixpkgs.nixlore.dev> <263712.rc1375238283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263712#discussion_r1375253966
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10355,6 +10355,8 @@ with pkgs;
>  
>    jump = callPackage ../tools/system/jump { };
>  
> +  lanzaboote-tool = callPackage ../tools/system/lanzaboote/tool.nix { };

Addressed.
