From: "Iizuki" <Iizuki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve NixOS error messages for systemd.services config
Date: Sat, 05 Sep 2026 11:01:13 +0000
Message-ID: <275296.c5551323074@nixpkgs.nixlore.dev>
In-Reply-To: <275296@nixpkgs.nixlore.dev>
References: <275296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275296#issuecomment-5551323074
X-GitHub-Login: Iizuki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just providing another example how this error may be encountered:

As a nix newbie I ran into it in systemd-networkd configs. I had converted a network file that most certainly worked on a non-nixos box. After some double checking & trial and error I discovered my error was providing booleans as strings. E.g. `UseDomains = "true";` instead of `UseDomains = true;`.
