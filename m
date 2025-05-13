From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc: missing standard library documentation
Date: Tue, 13 May 2025 09:28:37 +0000
Message-ID: <405914.c2875720642@nixpkgs.nixlore.dev>
In-Reply-To: <405914@nixpkgs.nixlore.dev>
References: <405914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/405914#issuecomment-2875720642
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais What action would you recommend with regards to the nearing NixOS 25.05 release? Moving `stdenv.targetPlatform.rust.rustcTargetSpec` to the end of the targets list should be harmless, but before I create a staging PR (which would then have to be backported to 25.05), I'd like to hear your opinion. I doubt we'll hear back from upstream before the release of 25.05.
