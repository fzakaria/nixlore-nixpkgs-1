From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lnav: add prql support
Date: Tue, 10 Dec 2024 19:12:39 +0000
Message-ID: <349284.c2532653137@nixpkgs.nixlore.dev>
In-Reply-To: <349284@nixpkgs.nixlore.dev>
References: <349284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349284#issuecomment-2532653137
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure cross-compilation fully works between two Darwin archs, but you can use Rosetta for testing with the `--system x86_64-darwin` flag
