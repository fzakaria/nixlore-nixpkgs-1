From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] wahjam: init at 1.3.1-unstable-2023-05-30
Date: Sat, 12 Jul 2025 21:52:37 +0000
Message-ID: <424674.rc2202940669@nixpkgs.nixlore.dev>
In-Reply-To: <424674.rc2202915153@nixpkgs.nixlore.dev>
References: <424674@nixpkgs.nixlore.dev> <424674.rc2202915153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424674#discussion_r2202940669
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16340,6 +16340,8 @@ with pkgs;
>  
>    wacomtablet = libsForQt5.callPackage ../tools/misc/wacomtablet { };
>  
> +  wahjam = libsForQt5.callPackage ../applications/audio/wahjam { };
> +

Ah, sorry, yeah, if it really needs libsForQt5, we should use your initial approach: audio/wahjam + all-packages.
