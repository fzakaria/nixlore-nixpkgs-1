From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 21:25:35 +0000
Message-ID: <337109.c2330174474@nixpkgs.nixlore.dev>
In-Reply-To: <337109@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#issuecomment-2330174474
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  blocking my pr seems incredibility hostile to me. 

nothings personal or being blocked.

> Like I already said in the other pr @fsnkty admitted they are unable to work on this and the pr is incomplete.

it needs testing and some minor fixup, it's been in use by multiple people for months now including myself, qbit is a bizarre program and I simply didn't want to have the module included just for it to break in bizarre ways due to some qbit feature I was unaware of.
it's simply nicer to get stuff right in the first PR instead of messing about with stages of them and messing about with the config/settings of what people already have done.
I mean if you take a look at the Todo list it's testing, making tests and an option type left.
I hope you understand it well, though if you do id really appreciate your insight into how qbit consumes new config ^^`

> I rather have a working service that doesn't have all the options it possibility could than a pr that has been open for years that is almost perfect. 

take what works 100% then, no sense in nearly duplicating work and rerequesting reviews, it also creates more work for anyone who now has to work around and refine the module you've made, or argue for a change in it's config

> My pr is finished and already has 4 reviews, blocking it at this point seems like whoever was first gets to merge their pr. Not whoever has the better and more active pr with more approval.

not being blocked, just please be cautious of the extra work this causes for yourself and for anyone else who wants to work on the module as it'd now make extra changes.
that PR of mine has some discussion on how to handle things like port config/setting and has afaict decent structure and good practices on stuff like service hardening, please take that into consideration at the very least, let's avoid creating extra work 😞
