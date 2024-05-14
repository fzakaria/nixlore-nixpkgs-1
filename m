From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pillow-heif: disable av1 tests on aarch64-darwin
Date: Tue, 14 May 2024 20:54:05 +0000
Message-ID: <311623.c2111122134@nixpkgs.nixlore.dev>
In-Reply-To: <311623@nixpkgs.nixlore.dev>
References: <311623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311623#issuecomment-2111122134
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should first try building `libaom` on aarch64-darwin with SVE support (added in 3.9.0) disabled
