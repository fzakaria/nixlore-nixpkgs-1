From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: make cairo optional
Date: Tue, 21 Jan 2025 13:37:03 +0000
Message-ID: <375289.rc1923744563@nixpkgs.nixlore.dev>
In-Reply-To: <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
References: <375289@nixpkgs.nixlore.dev> <375289.patch.4fc79e674c33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375289#discussion_r1923744563
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
> @@ -34,6 +34,7 @@
>    libXcursor,
>    libXi,
>    libXpm,
> +  libXft,



nit: please keep them sorted
