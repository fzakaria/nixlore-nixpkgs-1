From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] errands: init at 45.1.9
Date: Fri, 05 Jan 2024 18:08:34 +0000
Message-ID: <278951.rc1443204841@nixpkgs.nixlore.dev>
In-Reply-To: <278951.r1806562802@nixpkgs.nixlore.dev>
References: <278951@nixpkgs.nixlore.dev> <278951.r1806562802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278951#discussion_r1443204841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7753,6 +7753,8 @@ with pkgs;
>  
>    epubcheck = callPackage ../tools/text/epubcheck { };
>  
> +  errands = callPackage ../applications/misc/errands { };

You can migrate this to by-name hierarchy.
