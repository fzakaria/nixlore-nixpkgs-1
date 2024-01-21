From: "viluon" <viluon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccemux: mark broken (download fails hash validation)
Date: Sun, 21 Jan 2024 22:41:29 +0000
Message-ID: <272193.c1902790128@nixpkgs.nixlore.dev>
In-Reply-To: <272193@nixpkgs.nixlore.dev>
References: <272193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272193#issuecomment-1902790128
X-GitHub-Login: viluon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per @SquidDev's [response](https://github.com/CCEmuX/CCEmuX/issues/167#issuecomment-1902780521), it should be safe to just update the hash, although the package will remain flaky.

I agree that a full Nix build would be better, maybe the original packager @CrazedProgrammer has tried this in the past? I've had little luck with Gradle builds in Nix myself, but maybe this is a simple enough project that it could work.
