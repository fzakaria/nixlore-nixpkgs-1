From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] compiler-explorer: init at 10723
Date: Fri, 01 Mar 2024 14:22:18 +0000
Message-ID: <290706.c1973292655@nixpkgs.nixlore.dev>
In-Reply-To: <290706@nixpkgs.nixlore.dev>
References: <290706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290706#issuecomment-1973292655
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is a massive piece of work! I've been looking at packaging this as well, though my package is fairly bare bones. It's good to see a PR!
> 
> My main comment is that configuration should be split from the package itself which should only build the server.
> 
> My second comment is that the derivation is very complex, and more bespoke than I think it needs to be. In my experimenting, the default npmInstallPhase seems to work ok. If possible, it's always nicer to keep things minimal.
> 
> Atemu is also right in that IFD is banned in nixpkgs, but I think this can be avoided with not too much work. The configuration files (or some way to generate them) are necessary I think. Upstream does ship with some defaults but these are (1) PATH-using and (2) numerous in quantity, more than most users would want. So, I think Nixos modules are a good fit here but I'm not sure how package configuration files are usually handled (@Atemu ?).
> 
> Finally, let me know if you'd like to work together on this! I have some thoughts on how it can be cleaned up a bit, and also an interest in seeing it merged :)

Please!

I would love to improve this, and your contributions are very welcome.  Let's work to make this mergeable 💯 

I'm 100% open to discussion and to change everything if needed, so let's work together.
