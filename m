From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Fri, 26 Apr 2024 16:07:30 +0000
Message-ID: <306767.c2079682838@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2079682838
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You can read https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming to make a choice.
> 
> 
> 
> I read that part but it doesn't clear the ambiguity of this situation. And doesn't talk about potential trademark issues.
> 
> 
> 
> That kind of projects already make many people anxious with respect to legality.
> 
> 
> 
> For instance, the decomp of Ocarina of Time explicitly avoids any references to "Zelda" or "Ocarina of Time".
> 
> 
> 
> I really don't like `pd` (it's slang for fagg*t in french) but I thought maintainers might push back on `perfect_dark`.
> 
> 

The thing for me is that it kinda overly obscures what it's for, and usually shorter names are reserved for more 'fundamental' tools like `ar` and `cc`, and it's kinda silly to me that Perfect Dark gets to have `pd` purely to disguise it from Nintendo's eyes. Really, if that's the sole purpose, then there needs to be a formal policy drafted regarding the status of Nintendo property, or other pieces of software that could contain Nintendo property, on Nixpkgs.

Thankfully, the worst you can do is to have one or maybe several repos in nix-community that contain these packages, away from Big N's eyes... 👀
