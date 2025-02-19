From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breeze-icons: add qtsvg as a propagatedBuildInput
Date: Wed, 19 Feb 2025 10:56:20 +0000
Message-ID: <383340.rc1961461729@nixpkgs.nixlore.dev>
In-Reply-To: <383340.rc1961454022@nixpkgs.nixlore.dev>
References: <383340@nixpkgs.nixlore.dev> <383340.rc1961454022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383340#discussion_r1961461729
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/breeze-icons/default.nix b/pkgs/kde/frameworks/breeze-icons/default.nix
> @@ -11,6 +12,11 @@ mkKdeDerivation {
>      libxml2
>    ];
>  
> +  # Fixes missing icons in non-qt desktop envirunments

amended it
