From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tectonic: 0.15.0 -> 0.15.0-unstable-2025-02-21
Date: Sun, 23 Feb 2025 21:39:19 +0000
Message-ID: <384610.c2677130492@nixpkgs.nixlore.dev>
In-Reply-To: <384610@nixpkgs.nixlore.dev>
References: <384610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384610#issuecomment-2677130492
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes this build error:

- https://github.com/tectonic-typesetting/tectonic/issues/1263

It builds now with this update, but the `tectonic.passthru.tests` is failing.. Haven't found time now to fix this.
