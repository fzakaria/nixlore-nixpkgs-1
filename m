From: "crabdancing" <crabdancing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unl0kr for ZFS encryption
Date: Thu, 13 Jun 2024 17:28:32 +0000
Message-ID: <319449.c2166395422@nixpkgs.nixlore.dev>
In-Reply-To: <319449@nixpkgs.nixlore.dev>
References: <319449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319449#issuecomment-2166395422
X-GitHub-Login: crabdancing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not seeing a better option, I guess I'll ping @raitobezarius for ZFS relatedness (on the basis of CODEOWNERS) Hopefully this turns out better :)

Edit: Oh, interesting! It looks like there is a `meta.maintainers` in `unl0kr.nix`. That didn't turn up when probing it in `nix repl`, so I didn't notice at first. I guess I'll also ping @tomfitzhenry on that basis.
