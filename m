From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.gwenview: build with qtimageformats
Date: Sun, 17 Mar 2024 15:10:22 +0000
Message-ID: <296647.rc1527532309@nixpkgs.nixlore.dev>
In-Reply-To: <296647.patch.c0699a193ee0@nixpkgs.nixlore.dev>
References: <296647@nixpkgs.nixlore.dev> <296647.patch.c0699a193ee0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296647#discussion_r1527532309
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/gear/gwenview/default.nix b/pkgs/kde/gear/gwenview/default.nix
> @@ -2,6 +2,7 @@
>    mkKdeDerivation,
>    qtsvg,
>    qtwayland,
> +  qtimageformats,

Can you add a comment for this? It's the only non-hard dependency in the list, and it would be nice to know why it was added later.
