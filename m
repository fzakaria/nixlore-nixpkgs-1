From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mongodb-ce: init at 7.0.12
Date: Wed, 14 Aug 2024 08:55:52 +0000
Message-ID: <333623.rc1716555535@nixpkgs.nixlore.dev>
In-Reply-To: <333623.rc1715061585@nixpkgs.nixlore.dev>
References: <333623@nixpkgs.nixlore.dev> <333623.rc1715061585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333623#discussion_r1716555535
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mongodb-ce-bin/package.nix b/pkgs/by-name/mo/mongodb-ce-bin/package.nix

I am not sitting the entire day in my GitHub notifications.

We have meta.sourceProvenance to convey whether a package is built from source (the implicit default) or if it is from binary. We don't need to rely on the package name like ArchLinux for that. If a package has only one option, then we don't add another suffix because why should we? Some packages like tensorflow or firefox have two variants because they have different features sets, optimizations or the source variants are hard to maintain (I am looking at you bazel).

If there is not such reason, we should not add a -bin suffix.
