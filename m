From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivial-builders: init addTmateBreakpoint
Date: Sun, 08 Sep 2024 22:40:42 +0000
Message-ID: <334924.rc1749382037@nixpkgs.nixlore.dev>
In-Reply-To: <334924.rc1749339558@nixpkgs.nixlore.dev>
References: <334924@nixpkgs.nixlore.dev> <334924.rc1749339558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334924#discussion_r1749382037
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix

Agree with Robert that this isn't a trivial builder. 

I prefer hanging this off of the `tmate` derivation as a passthru `tmate.breakpointHook`, following the existing `breakpointHook` that uses [`cntr`](https://github.com/Mic92/cntr).
