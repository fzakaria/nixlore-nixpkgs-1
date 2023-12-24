From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.10.1 -> 0.10.3
Date: Sun, 24 Dec 2023 23:51:30 +0000
Message-ID: <274180.rc1435892668@nixpkgs.nixlore.dev>
In-Reply-To: <274180.patch.733f8a37c554@nixpkgs.nixlore.dev>
References: <274180@nixpkgs.nixlore.dev> <274180.patch.733f8a37c554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274180#discussion_r1435892668
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -4,7 +4,7 @@
>  , appimageTools
>  , makeWrapper
>  # graphs will not sync without matching upstream's major electron version

Should we move this comment to `all-package.nix` now? I think it'll be most useful where the version is being pinned.
