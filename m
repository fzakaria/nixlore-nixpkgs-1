From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Sun, 01 Feb 2026 09:27:09 +0000
Message-ID: <342570.c3830701444@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3830701444
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Duckstation is now actively blocking building on NixOS and seems to have added an additional restriction for packaging on their license after this commit [stenzek/duckstation@b20c2b2](https://github.com/stenzek/duckstation/commit/b20c2b281f7bb3bb2ac0f7cf2d12a3668f7351e9)
> 
> To my best knowledge this has zero legal value if you're not directly distributing their files or editing them. Nothing can stop you from making a software completely separate from theirs (aka nix) that happens to download their software directly from them and interact (install/patch) with it.
> 
> Even if you didn't want to patch the nixos block, you can just unset the relevant environment variables before you build it and maybe figure out a way to provide a fake /etc/os-release.
> 
> That said, even if I like the idea of making assholes angry, I personally believe people like this and their software do not deserve your time at all...

Despite is this "legal" or not, I personally think that we should "respect" this decision noneless. 
We can just ship appimage and mark unfree and that's it.
