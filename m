From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: fixes for strictDeps = true
Date: Mon, 25 Nov 2024 16:14:55 +0000
Message-ID: <355844.rc1856894390@nixpkgs.nixlore.dev>
In-Reply-To: <355844.patch.5d5ea9bbde04@nixpkgs.nixlore.dev>
References: <355844@nixpkgs.nixlore.dev> <355844.patch.5d5ea9bbde04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355844#discussion_r1856894390
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix

Cherry-picked 5d5ea9bbde04572af937fe04682bf918eb66bffc against master and did a build on a representative package `altair` that uses `appimageTools.extract`. ✅
