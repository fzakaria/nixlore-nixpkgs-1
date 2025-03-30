From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-24.11] orca-slicer: v2.3.0-rc -> v2.3.0
Date: Sun, 30 Mar 2025 00:12:30 +0000
Message-ID: <392957.c2764300973@nixpkgs.nixlore.dev>
In-Reply-To: <392957@nixpkgs.nixlore.dev>
References: <392957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392957#issuecomment-2764300973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm going to create another one on master just to fix the package compilation on GCC < 14.

Merged!

> Then…about `libnoise`…should we just backport it as is on master or try to use the Orca Slicer fork? The current one kind of screams "unstable" with its version, even though the code should be pretty much the same.

I don't think we should deviate from what is being done on `master`.
