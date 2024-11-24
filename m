From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shogun: disable hanging tests on aarch64-darwin
Date: Sun, 24 Nov 2024 22:02:32 +0000
Message-ID: <356715.c2496256735@nixpkgs.nixlore.dev>
In-Reply-To: <356715@nixpkgs.nixlore.dev>
References: <356715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356715#issuecomment-2496256735
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer not to disable all tests if skipping the failing ones is enough by adding the to `excludeTestsRegex`.

Also it seems that the serialization test is broken in all systems, and the linux-aarch64 also hangs.

I'll work on this.
