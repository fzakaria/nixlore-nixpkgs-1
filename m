From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: darawich
Date: Mon, 14 Apr 2025 17:10:28 +0000
Message-ID: <345622.c2802360517@nixpkgs.nixlore.dev>
In-Reply-To: <345622@nixpkgs.nixlore.dev>
References: <345622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345622#issuecomment-2802360517
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does somebody know of projects already packaged into nixpkgs using the same stack that I can use as a template?

Started taking a look into this, Mastodon seems to be quite a similar stack. https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/mastodon

It appears that upstream's `Gemfile.lock` does not yet have checksums (and there is not support for that yet in nixpkgs, see #372597), so we will need a `gemset.nix` file just like Mastodon.

I have never used Ruby before so I'm very unfamiliar with the ecosystem, it would be great if someone could package this instead. Otherwise, if no one steps up, I can perhaps give it a try in a few weeks. I'll be happy to test any attempts to package this.
