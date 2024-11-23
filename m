From: "rytswd" <rytswd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kubernetes-kcp: init at 0.26.0
Date: Sat, 23 Nov 2024 22:59:19 +0000
Message-ID: <357444.c2495680583@nixpkgs.nixlore.dev>
In-Reply-To: <357444@nixpkgs.nixlore.dev>
References: <357444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357444#issuecomment-2495680583
X-GitHub-Login: rytswd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa Thanks for the review! I made the suggested changes and a few adjustments (namely argument for `stdenv` ~~and additional binaries of kubectl plugins~~).

I also went ahead to squash the code change commits into a single commit. My understanding is that I will need to keep the contributor addition commit separate, so that was kept as is. Rebase / squash / force-push made it difficult to see the diff, but I hope this one is simple enough to wrap your head around the change 🙏
