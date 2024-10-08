From: "erikeah" <erikeah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kamp: init at 0.2.1
Date: Tue, 08 Oct 2024 07:09:23 +0000
Message-ID: <347089.rc1791318972@nixpkgs.nixlore.dev>
In-Reply-To: <347089.rc1791276513@nixpkgs.nixlore.dev>
References: <347089@nixpkgs.nixlore.dev> <347089.rc1791276513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347089#discussion_r1791318972
X-GitHub-Login: erikeah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8995,6 +8995,8 @@ with pkgs;
>  
>    kakoune-cr = callPackage ../tools/misc/kakoune-cr { crystal = crystal_1_2; };
>  
> +  kamp = callPackage ../by-name/ka/kamp/package.nix { };
> +

Thanks, I will change it!
