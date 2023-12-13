From: "fr33zing" <fr33zing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freecad-realthunder: init at 2023.01.31
Date: Wed, 13 Dec 2023 00:11:08 +0000
Message-ID: <273555.rc1424703014@nixpkgs.nixlore.dev>
In-Reply-To: <273555.rc1423262289@nixpkgs.nixlore.dev>
References: <273555@nixpkgs.nixlore.dev> <273555.rc1423262289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273555#discussion_r1424703014
X-GitHub-Login: fr33zing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/freecad/generic.nix b/pkgs/applications/graphics/freecad/generic.nix
> @@ -0,0 +1,175 @@
> +{ python3Packages, pname, version, owner, rev, hash, patches }:

I remove python3Packages but I found that passing src instead was more cumbersome because then I needed to pass fetchFromGithub in and it just felt a lot messier. I think it's better how it is (but we can do the src passing way anyway if you still think we should)
