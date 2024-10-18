From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-analyzer: use current LLVM version
Date: Fri, 18 Oct 2024 14:21:01 +0000
Message-ID: <349410.c2422594478@nixpkgs.nixlore.dev>
In-Reply-To: <349410@nixpkgs.nixlore.dev>
References: <349410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349410#issuecomment-2422594478
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy historically we had all clang tools in the clang-tools package. At some point clang started to have them as well in their own package but unwrapped. I think we should move the wrapper all to the clang package because we sometimes end up with the unwrapped version in devshells if both packages are included, breaking things.
