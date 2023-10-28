From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Cardboard updates
Date: Sat, 28 Oct 2023 13:07:02 +0000
Message-ID: <263481.c1783805442@nixpkgs.nixlore.dev>
In-Reply-To: <263481@nixpkgs.nixlore.dev>
References: <263481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263481#issuecomment-1783805442
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i managed to boot into what seemed to be cardboard. keybindings from `~/.config/cardboard/cardboardrc` appeared to not respond tho that might be something on my end - i've yet to figure out what was up with that. `journalctl -xe` seemed to come up blank when queried for `cardboard`.

edit: i hadn't tried with earlier configurations tho so i don't intend to blame this PR.
