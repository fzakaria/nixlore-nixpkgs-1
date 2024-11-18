From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.wolframalpha: init at 5.1.3
Date: Mon, 18 Nov 2024 07:06:56 +0000
Message-ID: <342110.rc1845987045@nixpkgs.nixlore.dev>
In-Reply-To: <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
References: <342110@nixpkgs.nixlore.dev> <342110.patch.bbda2abc320f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342110#discussion_r1845987045
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -31,6 +31,8 @@ self: super: with self; {
>  
>    abjad = callPackage ../development/python-modules/abjad { };
>  
> +  wolframalpha = callPackage ../development/python-modules/wolframalpha { };

Would be best to have it sorted :)
