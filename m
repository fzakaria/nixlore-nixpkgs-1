From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Basic flake.nix results in `error: attribute 'currentSystem' missing` on `nix build`
Date: Sat, 13 Apr 2024 00:24:14 +0000
Message-ID: <303736.c2052724983@nixpkgs.nixlore.dev>
In-Reply-To: <303736@nixpkgs.nixlore.dev>
References: <303736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303736#issuecomment-2052724983
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @lunaneff -- that indeed was the issue. I'm confused however: Specifying `system` isn't required in other invocations, eg in `nix-shell`. Why is it failing here? Shouldn't it ought to default to the host system?

This seems like a real footgun.
