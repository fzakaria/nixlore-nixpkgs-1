From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse.service does not activate from its socket
Date: Sun, 13 Oct 2024 08:11:01 +0000
Message-ID: <348155.c2408876362@nixpkgs.nixlore.dev>
In-Reply-To: <348155@nixpkgs.nixlore.dev>
References: <348155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348155#issuecomment-2408876362
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wait, that's not the real socket. `/run/user/1000/pulse/pid` is not the activating socket at all, it's something Pipewire I'm not even sure creates. Why does Qemu need that?
