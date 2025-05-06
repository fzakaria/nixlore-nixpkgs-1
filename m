From: "lyynd" <lyynd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/direnv: fix silent option... again
Date: Tue, 06 May 2025 10:06:37 +0000
Message-ID: <402399.c2853988185@nixpkgs.nixlore.dev>
In-Reply-To: <402399@nixpkgs.nixlore.dev>
References: <402399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402399#issuecomment-2853988185
X-GitHub-Login: lyynd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was investigating this on my own because I didn't find this PR. `finalPackage` does not work because the code inside the hook still references original unwrapped `direnv`. I don't know if there is a way to wrap a binary and rewrite all the references to self inside it.
