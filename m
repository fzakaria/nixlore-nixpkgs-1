From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unityhub: Unity Hub logging out after fully closing every time
Date: Sat, 12 Oct 2024 21:30:20 +0000
Message-ID: <348032.c2408705201@nixpkgs.nixlore.dev>
In-Reply-To: <348032@nixpkgs.nixlore.dev>
References: <348032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348032#issuecomment-2408705201
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think UnityHub requires something that does support the Secret Service API to store credentials. I feel like there should be an alternative somehow, since other electron apps are able to store these secrets without it, but I'm not sure if this is something we can even fix on our end with UnityHub. It might be worth reporting this upstream or doing some more investigation if it does need some secret store, but for now I think the easy solution is to install something that supports  the org.freedesktop.secrets DBus API, which I'm not sure there is other than KDE Wallet and GNOME Keyring.

Edit: it seems there are some [alternatives](https://superuser.com/a/1844014) too.
