From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxKernel.kernels.linux_zen: 6.12.10-zen1 -> 6.13.1-zen1
Date: Tue, 22 Apr 2025 09:37:08 +0000
Message-ID: <378925.c2820751185@nixpkgs.nixlore.dev>
In-Reply-To: <378925@nixpkgs.nixlore.dev>
References: <378925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378925#issuecomment-2820751185
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This kernel update and all the subsequent updates to linux_zen were not backported, so stable users still are running 6.12.10. Is this an intentional decision? Is a minor version bump not possible/allowed for stable?
I have no knowledge in kernel maintenance in nixpkgs, just noticed that my kernel did not receive updates over a longer period of time.
