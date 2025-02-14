From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Move `lib` to a separate repository
Date: Fri, 14 Feb 2025 17:53:11 +0000
Message-ID: <381862.c2659939129@nixpkgs.nixlore.dev>
In-Reply-To: <381862@nixpkgs.nixlore.dev>
References: <381862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381862#issuecomment-2659939129
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [...] my impression is that the main motivation here is to enforce boundaries: ensure that `lib` is independent of the rest of Nixpkgs. 

That is  definitely not the only motivation. The nixpkgs lib is useful in and of its own to build downstream projects that do not require `nixos` or `pkgs`. The current monorepo structure requires such projects to download a 65+MB tarball as a flake just for lib.
For that reason, people have already started maintaining an outside fork of nixpkgs lib.
The question here is do we want to have an "official" lib that useful instead of community ports.
