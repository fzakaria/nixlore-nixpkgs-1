From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: sourcehut: fix some binary paths
Date: Wed, 29 May 2024 15:45:01 +0000
Message-ID: <314917.c2137730046@nixpkgs.nixlore.dev>
In-Reply-To: <314917@nixpkgs.nixlore.dev>
References: <314917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314917#issuecomment-2137730046
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is quite curious indeed. Do you happen to have any sample of the corrupted files? I wonder what the imports have been overwritten with, and what has triggered the issue in the first place...

In any case, I have no problems to report when running the NixOS tests on an x86 machine, but I am having trouble in running them on an AArch64 system. It just looks like a timeout due to the lack of KVM acceleration, though. If this PR is not merged before the release of 24.05, then I will test it directly on my AArch64 production server and see how that goes, but I do not expect any major issues.
