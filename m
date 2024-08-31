From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing user service doesn't inherit system options
Date: Sat, 31 Aug 2024 14:13:18 +0000
Message-ID: <338480.c2322909281@nixpkgs.nixlore.dev>
In-Reply-To: <338480@nixpkgs.nixlore.dev>
References: <338480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/338480#issuecomment-2322909281
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I'm saying is, NixOS modules generally configure `systemd.services.<whatever>` not `systemd.user.services.<whatever>`. If we want to configure _both_, or even allow for configuring both, IMO it should be done the same way for all the modules (that it might apply to) rather than ad-hoc kludge added to individual services.
