From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-together: init at 0.1.0-alpha.26
Date: Fri, 12 Jan 2024 01:34:24 +0000
Message-ID: <280382.c1888270734@nixpkgs.nixlore.dev>
In-Reply-To: <280382@nixpkgs.nixlore.dev>
References: <280382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280382#issuecomment-1888270734
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @arthsmn I _think_ this is in a much better state. Let me know if there's anything else I'm missing! Thanks for your help.
> > 
> > 
> > I think you forgot the by-name category part, changing it will make the change to all-packages.nix unneeded. Other than this it seems just fine!
> 
> Ah, that makes sense - I moved over to that convention - there was a minor change for referring to `darwin.Security` over `Security`, but that seems to work fine. The `by-name` validation script passed for me.

Thanks for your contribution! Hope to see you here again.
