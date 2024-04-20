From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Sat, 20 Apr 2024 19:45:04 +0000
Message-ID: <289999.c2067765690@nixpkgs.nixlore.dev>
In-Reply-To: <289999@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#issuecomment-2067765690
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in this issue: https://github.com/NixOS/nixpkgs/issues/305610

The issue appears to be that, since this PR was created, `libcxxabi` was dropped in favor of `libcxx`.
