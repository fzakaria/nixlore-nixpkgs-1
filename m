From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: disable tests on x86_64-darwin
Date: Mon, 04 Nov 2024 11:40:58 +0000
Message-ID: <353485.c2454491318@nixpkgs.nixlore.dev>
In-Reply-To: <353485@nixpkgs.nixlore.dev>
References: <353485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353485#issuecomment-2454491318
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the usual practices in nixpkgs are, but my thinking was: (a) the failing tests look to be related to the test suite itself and not to the actual differences in behavior; (b) fixing that may take a long time, while it is beneficial to get the binaries into the nix cache; (c) it is kinda sad to disable LTO which appears to actually work fine. I guess disabling LTO is a safer option. I wanted to change this PR to disable LTO instead, but I see that you already opened #353576, thanks, and so I'm closing this.
