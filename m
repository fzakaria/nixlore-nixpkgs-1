From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/darkhttpd: fails to bind to ipv4 because of --ipv6 argument
Date: Fri, 19 Apr 2024 08:36:48 +0000
Message-ID: <297010.c2066101711@nixpkgs.nixlore.dev>
In-Reply-To: <297010@nixpkgs.nixlore.dev>
References: <297010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297010#issuecomment-2066101711
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit





We can detect if v4 or v6 is used (matching using regex with builtins.match ?).
I don’t mind creating pr with it, but it think we should find solution to this issue first




That sounds like a perfectly valid solution!
