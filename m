From: "MrSom3body" <MrSom3body@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vmware-modules
Date: Fri, 20 Sep 2024 09:22:07 +0000
Message-ID: <339507.c2363266181@nixpkgs.nixlore.dev>
In-Reply-To: <339507@nixpkgs.nixlore.dev>
References: <339507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339507#issuecomment-2363266181
X-GitHub-Login: MrSom3body
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you set the hash to a blank string nix should throw something along the lines of mismatched sha here's the correct one. Then you just use the one that nix provided
> 
> That's what I was expecting to happen. There should be a `Got` word somewhere in the logs but it only showed something like `using AAAA...AAA=`.

Did you look at the full logs with `nix log xyz`? There may be something else responsible for nix not returning the correct hash, but besides that, I can't come up with anything else.
