From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: fix build on x86_64-darwin
Date: Fri, 07 Jun 2024 10:20:31 +0000
Message-ID: <315922.c2154543114@nixpkgs.nixlore.dev>
In-Reply-To: <315922@nixpkgs.nixlore.dev>
References: <315922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315922#issuecomment-2154543114
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a possibility, @wegank, thanks for the suggestion. Personally I see too little value it in and think the trade-off between unstable support on x86 and aarch64 vs. stable version without support on aarch64 isn't worth it.
