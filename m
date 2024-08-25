From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] automake117x: init 1.17
Date: Sun, 25 Aug 2024 18:39:24 +0000
Message-ID: <329245.rc1730409979@nixpkgs.nixlore.dev>
In-Reply-To: <329245.rc1726737316@nixpkgs.nixlore.dev>
References: <329245@nixpkgs.nixlore.dev> <329245.rc1726737316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329245#discussion_r1730409979
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/automake/automake-1.17.x.nix b/pkgs/development/tools/misc/automake/automake-1.17.x.nix

> inherit from the callPackage in all-packages

Ah, I see https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions suggests a few workarounds. I can try that one instead.
