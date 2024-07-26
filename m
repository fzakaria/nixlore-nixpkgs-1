From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Fri, 26 Jul 2024 08:42:11 +0000
Message-ID: <329939.rc1692716639@nixpkgs.nixlore.dev>
In-Reply-To: <329939.patch.d5322442e625@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.patch.d5322442e625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1692716639
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch b/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch

Is moving the implementation of `determine_root` necessary?
