From: "aquagarced" <aquagarced@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtWebEngine fails to compile
Date: Sat, 16 Mar 2024 15:01:05 +0000
Message-ID: <296206.c2002012702@nixpkgs.nixlore.dev>
In-Reply-To: <296206@nixpkgs.nixlore.dev>
References: <296206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/296206#issuecomment-2002012702
X-GitHub-Login: aquagarced
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this issue may have been the oom killer on the system I was using at the time. Error just seemed too weird, so I tested it. I tried compiling it on a system with the same configuration.nix and 32 GB of ram rather than 16, and it works now. I guess that's my bad, I assumed 16 GBs would've been enough
