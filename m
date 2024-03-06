From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: Fix build
Date: Wed, 06 Mar 2024 06:32:01 +0000
Message-ID: <293618.rc1513893429@nixpkgs.nixlore.dev>
In-Reply-To: <293618.patch.c5eaf0ed83f9@nixpkgs.nixlore.dev>
References: <293618@nixpkgs.nixlore.dev> <293618.patch.c5eaf0ed83f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293618#discussion_r1513893429
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bambu-studio/meshboolean-const.patch b/pkgs/applications/misc/bambu-studio/meshboolean-const.patch
> @@ -0,0 +1,21 @@
> +Fix build with cgal 5.6.1+

should this be reported upstream ?
