From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] relnotes: init at 0.1.2
Date: Thu, 12 Dec 2024 22:46:46 +0000
Message-ID: <277438.rc1882991615@nixpkgs.nixlore.dev>
In-Reply-To: <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
References: <277438@nixpkgs.nixlore.dev> <277438.patch.be5c5b714ca3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277438#discussion_r1882991615
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/relnotes/package.nix b/pkgs/by-name/re/relnotes/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  darwin,

Currently we use Apple SDK.
Try to remove references to Darwin on the code.
