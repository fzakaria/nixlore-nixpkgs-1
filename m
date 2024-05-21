From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.{cov-core,nose-cov,dyn,pylti}: drop
Date: Tue, 21 May 2024 17:12:10 +0000
Message-ID: <313182.rc1608675358@nixpkgs.nixlore.dev>
In-Reply-To: <313182.rc1608597862@nixpkgs.nixlore.dev>
References: <313182@nixpkgs.nixlore.dev> <313182.rc1608597862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313182#discussion_r1608675358
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -142,6 +143,7 @@ mapAliases ({
>    doctest-ignore-unicode = throw "doctest-ignore-unicode has been removed since it has been unmaintained for 11 years"; # added 2024-05-20
>    dogpile_cache = dogpile-cache; # added 2021-10-28
>    dogpile-core = throw "dogpile-core is no longer maintained, use dogpile-cache instead"; # added 2021-11-20
> +  dyn = throw "dyn has been removed because it is no longer maintained"; # added 2024-05-20

Uhhh, you are right... I have no idea where I looked at then. Must've checkex the wrong one. I'll unfortunately have to cloae this PR since I don't have time to fix it :(
