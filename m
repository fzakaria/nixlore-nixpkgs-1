From: "madeddie" <madeddie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openhue-cli: init at 0.18
Date: Wed, 07 May 2025 20:51:31 +0000
Message-ID: <402853.c2860320972@nixpkgs.nixlore.dev>
In-Reply-To: <402853@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853#issuecomment-2860320972
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient apologies for the after-approval change. I noticed the `version` output of the binary was useless because I forgot the project uses goreleaser to build the binary which injects these vars by default.
There's also a `Built at` output, but I've left that as an unknown since I don't see more than 1 other go binary in nixpkgs do anything useful there.

On another note, a new version of the binary just released. Do you think it makes sense to update this PR to that version or wait for this to get merged and start an update PR?
