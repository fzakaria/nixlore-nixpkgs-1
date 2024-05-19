From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsa-scarlett-gui: fix path of alsactl
Date: Sun, 19 May 2024 19:44:37 +0000
Message-ID: <312526.c2119340374@nixpkgs.nixlore.dev>
In-Reply-To: <312526@nixpkgs.nixlore.dev>
References: <312526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312526#issuecomment-2119340374
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Our of four changes, only one is mentioned in the MR description; I'm not saying they're bad choices, but lack of documentation for the reasoning behind changes becomes a burden over time.
> 
> I've changed the description. `repo = pname` is an anti-pattern, and `sha256 =` and `--replace` are deprecated.

Thanks; I know it's a small thing, but with so many people involved in the project, anything that can clarify intent is helpful.
 
> > I think it would also be a gift to future maintainers if you documented that the reason you're confident that just using the bare call to `alsactl` will work is because you know the wrapper will guarante that it is in the path.
> 
> I'm happy to change to the full nix store path. Let me know which you would prefer.

Full store path or bare command with comment, I honestly don't have a preference, I just care about documentation; I guess you could say I have a bias because I consider using the store path to be self-documenting, but I don't feel that's the only way to do it.

I guess using the store path means you don't have to worry about me bikeshedding any comment. :)  (Not that I would likely do that anyway).
