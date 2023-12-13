From: "fr33zing" <fr33zing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Wed, 13 Dec 2023 00:07:51 +0000
Message-ID: <273555.rc1424701364@nixpkgs.nixlore.dev>
In-Reply-To: <273555.rc1424654133@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.rc1424654133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1424701364
X-GitHub-Login: fr33zing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/linkbranch.nix b/pkgs/applications/graphics/freecad/linkbranch.nix
> @@ -0,0 +1,8 @@
> +import ./generic.nix {
> +  pname = "freecad-linkbranch";
> +  version = "2023.01.31";

I figured I should go for the latest release version. Think I should go for the newer versions instead?
