From: "threadpanic" <threadpanic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LibreWolf is missing some settings
Date: Mon, 17 Jun 2024 20:49:57 +0000
Message-ID: <300107.c2174399006@nixpkgs.nixlore.dev>
In-Reply-To: <300107@nixpkgs.nixlore.dev>
References: <300107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300107#issuecomment-2174399006
X-GitHub-Login: threadpanic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I saw someone mentioning this bug in the Matrix chat. I didn't know about Nix and this particular problem. So something is different between Nix and Flatpak. If I remember correctly, Flatpak uses a lot of environment variables to make things work.. maybe that's something. I've looked at our preferences panel source. It could be that our code module fails to initialize for some reason. [code](https://codeberg.org/librewolf/source/src/branch/main/patches/pref-pane/pref-pane-small.patch#L29) Something with IPC or so might make this fail? Hope this helps, thanks
