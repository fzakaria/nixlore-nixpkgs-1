From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 13:47:02 +0000
Message-ID: <290122.rc1530404128@nixpkgs.nixlore.dev>
In-Reply-To: <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.patch.f0887fa04002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530404128
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/no-legacy-xorg.patch b/pkgs/applications/virtualization/virtualbox/guest-additions/no-legacy-xorg.patch
> @@ -0,0 +1,44 @@
> +diff --git a/src/VBox/Additions/linux/Makefile.kmk b/src/VBox/Additions/linux/Makefile.kmk

What's the source of this patch? If it's self-developed, a short explanation of why we need it would also be nice for people that are not deep in the weeds of vbox guest drivers.
