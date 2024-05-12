From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glance: init at 0.3.0
Date: Sun, 12 May 2024 11:07:28 +0000
Message-ID: <310955.rc1597613736@nixpkgs.nixlore.dev>
In-Reply-To: <310955.rc1597550884@nixpkgs.nixlore.dev>
References: <310955@nixpkgs.nixlore.dev> <310955.rc1597550884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310955#discussion_r1597613736
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -676,6 +676,8 @@ with pkgs;
>  
>    glade = callPackage ../development/tools/glade { };
>  
> +  glance = callPackage ../by-name/gl/glance/package.nix { };

noticed that from the failed action/check. thanks for confirming.
