From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The default binary path of `erlang` is not correct
Date: Fri, 01 Mar 2024 13:58:20 +0000
Message-ID: <292585.c1973254061@nixpkgs.nixlore.dev>
In-Reply-To: <292585@nixpkgs.nixlore.dev>
References: <292585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292585#issuecomment-1973254061
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering it's possible to use multiple of these binaries directly as common use cases, it wouldn't make sense to set `meta.mainProgram` here (which is what `nix run` looks at).

Instead, you can use `nix shell nixpkgs#erlang -c erl` for your use case.
