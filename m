From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pixman (`armv7l` cross)
Date: Wed, 27 Nov 2024 22:37:46 +0000
Message-ID: <359616.c2504922213@nixpkgs.nixlore.dev>
In-Reply-To: <359616@nixpkgs.nixlore.dev>
References: <359616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359616#issuecomment-2504922213
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the test! My guess would be that one of these upstream commits fixed it:
- https://gitlab.freedesktop.org/pixman/pixman/-/commit/63ae6af9a6f1d4c62239b9883ada72f32e6b4fff
- https://gitlab.freedesktop.org/pixman/pixman/-/commit/add7c8db45f7a253a3a20b0be3a2bfb304fea894
