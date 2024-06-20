From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: fix build, move to by-name
Date: Thu, 20 Jun 2024 11:33:11 +0000
Message-ID: <321236.rc1647430816@nixpkgs.nixlore.dev>
In-Reply-To: <321236.patch.8b7d6f8b0a09@nixpkgs.nixlore.dev>
References: <321236@nixpkgs.nixlore.dev> <321236.patch.8b7d6f8b0a09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321236#discussion_r1647430816
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/logseq/package.nix b/pkgs/by-name/lo/logseq/package.nix
> @@ -4,7 +4,7 @@
>  , appimageTools
>  , makeWrapper
>  # graphs will not sync without matching upstream's major electron version

I guess from the comment, `electron` should be `electron_30` here?
