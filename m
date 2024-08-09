From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MuseScore does not detect Muse Sounds Manager
Date: Fri, 09 Aug 2024 08:36:27 +0000
Message-ID: <318210.c2277446765@nixpkgs.nixlore.dev>
In-Reply-To: <318210@nixpkgs.nixlore.dev>
References: <318210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318210#issuecomment-2277446765
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Unfortunately, no, I haven't. Whenever I need to use MuseScore with MuseSounds (which is, all of the time), I launch MuseScore by doing `~/.local/state/nix/profile/bin/mscore` in the terminal, which is one of the workarounds I've stated which have MuseSounds working.

Alright, thanks! Yeah I've seen your comment above, and to my surprise `nix run nixpkgs#musescore` did indeed work. Maybe I'll just overwrite the mscore.desktop file with this command for now 😄 (Btw, thanks for the debugging effort you've put tinto this)
