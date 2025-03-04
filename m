From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: make notmuch optional
Date: Tue, 04 Mar 2025 18:34:16 +0000
Message-ID: <387060.rc1980006317@nixpkgs.nixlore.dev>
In-Reply-To: <387060.patch.ee8e5f77d01f@nixpkgs.nixlore.dev>
References: <387060@nixpkgs.nixlore.dev> <387060.patch.ee8e5f77d01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387060#discussion_r1980006317
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
> @@ -33,6 +33,7 @@
>    enableLua ? false,
>    enableSmimeKeys ? true,
>    withContrib ? true,
> +  enableNotmuch ? true,

Nit. Would withNotmuch be more appropriate here?
