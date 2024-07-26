From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vcpkg: support builtin-baseline without git
Date: Fri, 26 Jul 2024 12:55:14 +0000
Message-ID: <329939.rc1693023173@nixpkgs.nixlore.dev>
In-Reply-To: <329939.rc1692716639@nixpkgs.nixlore.dev>
References: <329939@nixpkgs.nixlore.dev> <329939.rc1692716639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329939#discussion_r1693023173
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch b/pkgs/by-name/vc/vcpkg-tool/read-bundle-info-from-root.patch

Sorry, maybe I wasn't clear. In your patch, I think you move the function `determine_root` from line 374 to line 518
I'm wondering if it is necessary
