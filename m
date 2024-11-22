From: "redxtech" <redxtech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp: add updateScript
Date: Fri, 22 Nov 2024 12:32:08 +0000
Message-ID: <358078.c2493654913@nixpkgs.nixlore.dev>
In-Reply-To: <358078@nixpkgs.nixlore.dev>
References: <358078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358078#issuecomment-2493654913
X-GitHub-Login: redxtech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have a look at the `nix-update` project maybe. It should be able to work similarly.

I've looked at this before, and while very useful, it requires a URL to be in the `src` attribute. Since it's the upstream repo, the `src` attribute is set to `./.`, so `nix-update` doesn't know what to do with it, and I'll have to manually re-build to get the proper `cargoHash` value.


> This fetcher has been added recently, do you have a recent enough nixpkgs revision ?

That was it! It must have been very recent, because I updated `nixpkgs` to latest just last week!
