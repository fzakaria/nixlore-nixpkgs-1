From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus-broker: 36 -> 37
Date: Sat, 21 Jun 2025 10:14:55 +0000
Message-ID: <417365.c2993504182@nixpkgs.nixlore.dev>
In-Reply-To: <417365@nixpkgs.nixlore.dev>
References: <417365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417365#issuecomment-2993504182
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I noticed that. I have a PR cooking to disallow (by default) to switch generations if certain derivations changed, like dbus, since we can't restart them. Of course with a way to force the switch if you really want to. 

I'm not sure we can do much here with the current way we switch systems, besides maybe simply not reloading dbus-broker at all if the version changed, but I suspect that we need to make changes to s-t-g to be able to do that.
