From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mumble: Enable build on Darwin
Date: Sat, 17 May 2025 14:17:26 +0000
Message-ID: <384691.rc2094133244@nixpkgs.nixlore.dev>
In-Reply-To: <384691.patch.b3277d1ce69c@nixpkgs.nixlore.dev>
References: <384691@nixpkgs.nixlore.dev> <384691.patch.b3277d1ce69c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384691#discussion_r2094133244
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mumble/disable-overlay-build.patch b/pkgs/applications/networking/mumble/disable-overlay-build.patch

Is this patch still needed after adding `(lib.cmakeBool "overlay" !stdenv.hostPlatform.isDarwin)` to the client build options?
