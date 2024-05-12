From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/libinput: Allow 'custom' acceleration profile
Date: Sun, 12 May 2024 21:11:55 +0000
Message-ID: <310631.c2106375835@nixpkgs.nixlore.dev>
In-Reply-To: <310631@nixpkgs.nixlore.dev>
References: <310631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310631#issuecomment-2106375835
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Mmmmmm... I personally tend to model this with a `types.attrTag` that allows options to be specified that are only relevant for the specific enum type, like this:
> 
> ```nix
> {
>   custom.stepMotion = [ ... ];
> }
> # or
> {
>   adaptive.pointsMotion = [ ... ];
> }
> ```
> 
> However I perfectly understand if this couldn't be done due to backwards compatibility reasons, or it's simply too complicated.

I think I understand the basic point you're making, but I have no idea how to implement it in the Nix language, and my Googling is coming up short :/

If this is something that's important (and you're able to help a newbie through it) I won't object, but otherwise I'd be inclined to leave it.
