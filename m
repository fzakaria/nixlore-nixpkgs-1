From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] csound-plugins: init at 1.0.2
Date: Tue, 04 Jun 2024 13:30:30 +0000
Message-ID: <317155.rc1626016234@nixpkgs.nixlore.dev>
In-Reply-To: <317155.rc1625818010@nixpkgs.nixlore.dev>
References: <317155@nixpkgs.nixlore.dev> <317155.rc1625818010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317155#discussion_r1626016234
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30116,6 +30116,10 @@ with pkgs;
>      inherit (pkgs.darwin.apple_sdk.frameworks) Accelerate AudioUnit CoreAudio CoreMIDI;
>    };
>  
> +  csound-plugins = callPackage ../applications/audio/csound/plugins.nix {

OK, will do.
