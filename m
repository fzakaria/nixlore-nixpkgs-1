From: "xervon" <xervon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xairedit: init at 1.8.1
Date: Tue, 14 May 2024 18:33:37 +0000
Message-ID: <310943.rc1600483628@nixpkgs.nixlore.dev>
In-Reply-To: <310943.rc1597551595@nixpkgs.nixlore.dev>
References: <310943@nixpkgs.nixlore.dev> <310943.rc1597551595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310943#discussion_r1600483628
X-GitHub-Login: xervon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35613,6 +35613,8 @@ with pkgs;
>  
>    x42-plugins = callPackage ../applications/audio/x42-plugins { };
>  
> +  xairedit = callPackage ../applications/audio/midas/xairedit.nix { };

How would I move this to the by-name architecture? Considering this is using a helper function to generate multiple packages with different names (x32mixer, m32mixer, xairmixer) and as far as I understood the by-name architecture you're only supposed to use files from that package's directory (or you can't use files outside that directory)?
