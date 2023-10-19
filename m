From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] syncat: init at 3.5.0
Date: Thu, 19 Oct 2023 21:10:23 +0000
Message-ID: <261889.rc1366113138@nixpkgs.nixlore.dev>
In-Reply-To: <261889.rc1366075764@nixpkgs.nixlore.dev>
References: <261889@nixpkgs.nixlore.dev> <261889.rc1366075764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261889#discussion_r1366113138
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/syncat/package.nix b/pkgs/by-name/sy/syncat/package.nix
> @@ -0,0 +1,28 @@
> +{ lib, rustPlatform, fetchFromGitHub, openssl, libgit2, pkg-config }:

Okay, that's news to me. I need to start checking the unstable manual... Thanks for the heads up!

Ignore my previous comment. Feel free to mark as resolved.
