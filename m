From: "TheArcaneBrony" <TheArcaneBrony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: out-of-your-element
Date: Mon, 16 Dec 2024 01:46:10 +0000
Message-ID: <291727.c2544314015@nixpkgs.nixlore.dev>
In-Reply-To: <291727@nixpkgs.nixlore.dev>
References: <291727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291727#issuecomment-2544314015
X-GitHub-Login: TheArcaneBrony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cgit.rory.gay/nix/OOYE-module.git/

Was working on my own module for a while, might be of interest?

For what it's worth, I took inspiration from the old Mjolnir module to have a pre-start script that writes the appservice registration to the bridge's own working directory. The discord token is exposed via systemd secrets.
