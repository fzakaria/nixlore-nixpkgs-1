From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: support Muse Sounds
Date: Sat, 21 Sep 2024 04:35:55 +0000
Message-ID: <342291.c2364996069@nixpkgs.nixlore.dev>
In-Reply-To: <342291@nixpkgs.nixlore.dev>
References: <342291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342291#issuecomment-2364996069
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also none of the panels that dock appear when I try to toggle it (like Timeline, Mixer, etc) but this seems unrelated also since it also happens with nixpkgs's 4.4.1.
> 
> This affects me too. Seems like incompatibility with our version of Qt. I hope to fix this as well, but I've made no clear progress so far

I am also affected by this issue and there is no specific error when trying to toggle the mixer.
4.4.1 and 4.4.2 tested.
Do we have a separate issue on git hub  to track this bug? (i tried searching but only found https://github.com/NixOS/nixpkgs/issues/180841)
@orivej @fdnt7 ?

Update: I have created an issue to track this bug. #343456
