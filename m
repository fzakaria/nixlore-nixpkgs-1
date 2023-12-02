From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notejot: fix build with newer vala
Date: Sat, 02 Dec 2023 13:28:48 +0000
Message-ID: <271543.rc1412800236@nixpkgs.nixlore.dev>
In-Reply-To: <271543.rc1412788658@nixpkgs.nixlore.dev>
References: <271543@nixpkgs.nixlore.dev> <271543.rc1412788658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271543#discussion_r1412800236
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
> @@ -41,6 +41,9 @@ stdenv.mkDerivation rec {
>      libgee
>    ];
>  
> +  # FIXME: test if next release fixes this
> +  patches = [ ./new-vala.patch];

Sadly I don't think so, the patch is in the middle of a discussion.
