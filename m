From: "KUD-00" <KUD-00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] marcel: init at 0.22.2
Date: Wed, 22 Nov 2023 17:37:22 +0000
Message-ID: <267461.rc1402463572@nixpkgs.nixlore.dev>
In-Reply-To: <267461.rc1401282958@nixpkgs.nixlore.dev>
References: <267461@nixpkgs.nixlore.dev> <267461.rc1401282958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267461#discussion_r1402463572
X-GitHub-Login: KUD-00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42068,4 +42068,6 @@ with pkgs;
>    code-maat = callPackage ../development/tools/code-maat {};
>  
>    mdhtml = callPackage ../tools/text/mdhtml { };
> +
> +  marcel = callPackage ../shells/marcel { };

now using new by-name hierarchy
