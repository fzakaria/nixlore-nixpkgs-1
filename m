From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dovecot: improve and harden systemd unit
Date: Sun, 06 Jul 2025 00:50:11 +0000
Message-ID: <418722.c3040495020@nixpkgs.nixlore.dev>
In-Reply-To: <418722@nixpkgs.nixlore.dev>
References: <418722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418722#issuecomment-3040495020
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try and gather details tomorrow or on monday.

My suspicion is that the `~@privileged` filter might remove the ability to kill or send signals to its own child processes.
I removed it for me now without applying your revert and will see if my server stops crashing randomly.
