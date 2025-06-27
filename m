From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot: not available on darwin platform
Date: Fri, 27 Jun 2025 13:28:54 +0000
Message-ID: <419753.c3013096603@nixpkgs.nixlore.dev>
In-Reply-To: <419753@nixpkgs.nixlore.dev>
References: <419753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419753#issuecomment-3013096603
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I put up a really early draft PR: https://github.com/NixOS/nixpkgs/pull/420528

It should be enough to build the `godot` package, and `--help` works, but I suspect there are going to be problems running it.  

If anyone can test and post results on the PR, that would be appreciated.
