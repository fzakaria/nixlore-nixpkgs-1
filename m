From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: grafana on aarch64-darwin
Date: Fri, 09 Feb 2024 16:53:52 +0000
Message-ID: <273998.c1936265519@nixpkgs.nixlore.dev>
In-Reply-To: <273998@nixpkgs.nixlore.dev>
References: <273998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273998#issuecomment-1936265519
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tel so I got around to taking a first look (sorry that it took me so long!)

One question: when you do `nix-build -A grafana.goModules`, do you also have a directory called `github.com/microsoft~nix~case~hack~1` in your `result` directory? That's most likely the explanation for that.

Please confirm that I'm not off chasing a different issue. But if that's the case, then we probably found a Nix bug that needs to be reported upstream.
