From: "just1602" <just1602@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neomutt: make notmuch optional
Date: Tue, 04 Mar 2025 18:50:49 +0000
Message-ID: <387060.rc1980040504@nixpkgs.nixlore.dev>
In-Reply-To: <387060.rc1980006317@nixpkgs.nixlore.dev>
References: <387060@nixpkgs.nixlore.dev> <387060.rc1980006317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387060#discussion_r1980040504
X-GitHub-Login: just1602
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neomutt/package.nix b/pkgs/by-name/ne/neomutt/package.nix
> @@ -33,6 +33,7 @@
>    enableLua ? false,
>    enableSmimeKeys ? true,
>    withContrib ? true,
> +  enableNotmuch ? true,

Yeah, I prefer the `with` prefix too, but as there was `enableLua` and `enableSmimekeys` I pick enable, but I'll switch to `with`.
