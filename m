From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Wed, 13 Dec 2023 05:06:25 +0000
Message-ID: <273555.rc1424852062@nixpkgs.nixlore.dev>
In-Reply-To: <273555.rc1424654133@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.rc1424654133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1424852062
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/linkbranch.nix b/pkgs/applications/graphics/freecad/linkbranch.nix
> @@ -0,0 +1,8 @@
> +import ./generic.nix {
> +  pname = "freecad-linkbranch";
> +  version = "2023.01.31";

Oh yeah, the newer releases are pre-releases
This version is good then
