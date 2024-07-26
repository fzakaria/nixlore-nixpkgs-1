From: "gracicot" <gracicot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Fri, 26 Jul 2024 13:04:48 +0000
Message-ID: <329939.rc1693034081@nixpkgs.nixlore.dev>
In-Reply-To: <329939.rc1692716639@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.rc1692716639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1693034081
X-GitHub-Login: gracicot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch b/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch

Ah! I see. I changed it so instead of moving the function to a public namespace, I add a new exposed function and forward the call to  `determine_root`
