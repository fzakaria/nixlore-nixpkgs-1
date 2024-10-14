From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Mon, 14 Oct 2024 14:43:41 +0000
Message-ID: <348370.rc1799643593@nixpkgs.nixlore.dev>
In-Reply-To: <348370.rc1799331687@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.rc1799331687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1799643593
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -23,6 +23,7 @@
>  , CoreFoundation
>  , Security
>  , SystemConfiguration
> +, libresolv

@SuperSandro2000 happy to oblige. Do you have a link to read up on the pkgs-by-name consideration? I am new to this, so I'd like to understand what it means so that I don't make a similar mistake in the future. Thanks.
