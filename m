From: "amozeo" <amozeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-x11-565.77-6.13
Date: Mon, 27 Jan 2025 16:50:08 +0000
Message-ID: <375730.c2616344806@nixpkgs.nixlore.dev>
In-Reply-To: <375730@nixpkgs.nixlore.dev>
References: <375730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375730#issuecomment-2616344806
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build still fails on release-24.11 branch (15754118c9d9058f67ebe5dd4171ed46a6848dc0), looks like the pr wasn't backported yet, and [auto backport of pr](https://github.com/NixOS/nixpkgs/pull/375838#issuecomment-2614115197) that fixed it failed.
