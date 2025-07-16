From: "aoli-al" <aoli-al@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Wed, 16 Jul 2025 22:09:58 +0000
Message-ID: <419026.c3081347579@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3081347579
X-GitHub-Login: aoli-al
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the confusion. #425814 depends on this PR. This PR does not fix jetbrains.jdk-17 and therefore src build fails. IMO, this PR should just cherry-pick the commit in #425814 and merge them together if we decide to pick this solution. 

#425529 is a dup. TBH I don't know which one is better. I'm fine with merging either one.
