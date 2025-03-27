From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Thu, 27 Mar 2025 20:57:18 +0000
Message-ID: <388463.c2759457606@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2759457606
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would suggest doing the cfg.settings stuff in a separate commit after all the others and have the initial 2.4 support be using the current settings options if that isn't too much work.

put it on my to-do list, but I don't feel like rebasing now :p

still not 100% sure about what options we can/should keep/remove, mainly the sieve & imapsieve ones... it's gonna depend on how easy they are to implement with the new generator

currently looking into sieve.scripts, sieve.pipeBins & imapsieve
