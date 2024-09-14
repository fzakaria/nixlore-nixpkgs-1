From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snips-sh: init at 0.4.0
Date: Sat, 14 Sep 2024 15:48:01 +0000
Message-ID: <341494.rc1759756000@nixpkgs.nixlore.dev>
In-Reply-To: <341494.rc1759697311@nixpkgs.nixlore.dev>
References: <341494@nixpkgs.nixlore.dev> <341494.rc1759697311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341494#discussion_r1759756000
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25756,6 +25756,8 @@ with pkgs;
>      php = php81;
>    };
>  
> +  snips-sh = callPackage ../by-name/sn/snips-sh/package.nix { withTensorflow = false; };

I believe you might have misunderstood the CI output: You can remove this line here entirely, no change to `all-packages.nix` necessary. Can you try that?
