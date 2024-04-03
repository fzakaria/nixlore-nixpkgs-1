From: "hamzaatwork" <hamzaatwork@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions-gui: init at 0.4.4
Date: Wed, 03 Apr 2024 09:10:07 +0000
Message-ID: <269518.c2033996888@nixpkgs.nixlore.dev>
In-Reply-To: <269518@nixpkgs.nixlore.dev>
References: <269518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269518#issuecomment-2033996888
X-GitHub-Login: hamzaatwork
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thank you for the detailed explanation!
> > I will follow what you suggested and see how far I can go. So far it seems I need to copy `nixos/modules/programs/mouse-actions.nix` file locally and enable/use that. I did not get the last few points about gui option and udev rules and I'm not sure how to transfer/use files in `pkgs/by-name/mo/mouse-actions-gui/*` locally. But I will re-read, explore, and try when I get home. Thank you @TomaSajt
> 
> I went ahead and did what I wrote down, here it is in my config: [TomaSajt/nixfiles@d4e3504](https://github.com/TomaSajt/nixfiles/commit/d4e35046cd0b568b15fca0a141d3693a29cbc3c2)

Works great! Thank you @TomaSajt   
I had to add my user to the `input` group.

This is not relevant but in case you've also run into it, how do you setup a `mouse-button-hold` + `scroll-wheel-up/down` trigger? I can't seem to get even the normal `mouse-wheel-up` working, and those window zones are not working either.
I tried using app-image on ubuntu but no luck there either. Maybe mouse-actions does not support all the things `easystroke` did.
