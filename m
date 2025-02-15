From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Sat, 15 Feb 2025 16:09:41 +0000
Message-ID: <354513.c2660986152@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-2660986152
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [@Frontear](https://github.com/Frontear) Can you please not tell people how they should or should not use NixOS?
> > Not everyone has "Nix packaging" in it's pure form as a hobby and sometimes just need to get work done and get on with their live.
> 
> I regret that this is how my comment came across, but I won't try to discredit how someone could have felt reading it. I apologize for how my comment came off, and I offer my apologies to the original poster and anyone else who felt upset or offended by what I had said. I most certainly did not intend to be rude, disparaging, and discouraging of other people's choices, despite that I acknowledge that my intent does not translate across the text, nor does it diminish the hostility and hurt someone could feel from it.

I don't think you came off as particularly rude, but I also disagree with your original comment. Don't get me wrong, I understand where you're coming from - if you're going to use Nix, you should try and use Nix for as much as you can. But there are times it just isn't fesible or practical. For example, if you're a software engineer using a specific toolchain for some code, odds are you'd like to be on the same binary build of that toolchain as everyone on your team - rather than using the Nix version of that binary - since you don't want to introduce bugs and not spot them because they aren't issues with how nix built that particular binary.

The steam-run solution works well for this purpose.
