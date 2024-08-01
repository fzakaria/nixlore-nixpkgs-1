From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Thu, 01 Aug 2024 00:12:00 +0000
Message-ID: <318614.rc1699234152@nixpkgs.nixlore.dev>
In-Reply-To: <318614.rc1699163961@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev> <318614.rc1699163961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#discussion_r1699234152
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake/setup-hook.sh b/pkgs/by-name/cm/cmake/setup-hook.sh

> But also then we probably want to replace nativeBuildInputs = [ cmake ] with nativeBuildInputs = [ cmakeHook ], cmakeHook propagating cmake, otherwise it's just annoying to write both

Yes, this is the exact idea of `wafHook`.
