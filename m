From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Sun, 08 Sep 2024 19:47:45 +0000
Message-ID: <334924.rc1749339558@nixpkgs.nixlore.dev>
In-Reply-To: <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.patch.ce2e243ad9af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1749339558
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix

This doesn't actually seem like a trivial builder to me.
I'd think it to be fine if this were in its own file in `pkgs/build-support`, referenced from `all-packages.nix` (which contains more than just packages anyway).

Maybe there's a better option I'm not thinking of. Might @infinisil have a suggestion?
