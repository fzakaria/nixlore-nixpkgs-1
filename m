From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `networking.hostName` requires reboot
Date: Tue, 24 Dec 2024 15:33:09 +0000
Message-ID: <363368.c2561236512@nixpkgs.nixlore.dev>
In-Reply-To: <363368@nixpkgs.nixlore.dev>
References: <363368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363368#issuecomment-2561236512
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the correct behaviour is here. I know that `sethostname()` is called very early during boot; I don't know whether changing it at runtime is a thing you can do without causing breakage.

What happens in other distros when you set the hostname?
