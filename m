From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/ssh: disable `authorizedKeysInHomedir` by default (v2)
Date: Wed, 04 Dec 2024 19:06:53 +0000
Message-ID: <350097.c2518333074@nixpkgs.nixlore.dev>
In-Reply-To: <350097@nixpkgs.nixlore.dev>
References: <350097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350097#issuecomment-2518333074
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Right, I don't know whether `nixos-anywhere` reports eval-time warnings with `--build-on-remote`.
> 
> This doesn't work if you run `nixos-anywhere` against the installer iso. [...] I can see also see other usecases where people want to add their ssh key after getting access to the installer.

Oh, I didn't realise this was about the installer environment, sorry  :sweat_smile: 

That's a fair point, the installer likely should set `authorizedKeysInHomedir`.  I'll shortly add a commit for that.
