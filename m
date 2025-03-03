From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tandoor-recipes: fix database leak when serving media
Date: Mon, 03 Mar 2025 14:56:34 +0000
Message-ID: <386167.c2694676200@nixpkgs.nixlore.dev>
In-Reply-To: <386167@nixpkgs.nixlore.dev>
References: <386167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386167#issuecomment-2694676200
X-GitHub-Login: undefined-landmark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick replies! 

Good point on the `MEDIA_ROOT` being obscured in the source code. I'll have to think what is a nice way to make it a bit more explicit. Given this fix already is breaking, it might be good to make the options setup a bit better, to reduce the need to create another breaking change in the future. Maybe it'll include a `dataDir` option, although I do like the simplicity of `stateDirectory`.

Thanks for the comments and pointer on using `stateVersion` ambroisie! I'll give it a try and will solve your comments.
