From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix build, move to by-name
Date: Thu, 20 Jun 2024 11:39:41 +0000
Message-ID: <321236.rc1647438336@nixpkgs.nixlore.dev>
In-Reply-To: <321236.rc1647430816@nixpkgs.nixlore.dev>
References: <321236@nixpkgs.nixlore.dev> <321236.rc1647430816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321236#discussion_r1647438336
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -4,7 +4,7 @@
>  , appimageTools
>  , makeWrapper
>  # graphs will not sync without matching upstream's major electron version

Electron 28?

https://github.com/logseq/logseq/blob/master/package.json#L116

https://github.com/logseq/logseq/issues/11378
