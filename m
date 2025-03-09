From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proton-ge-bin: cannot use with lutris due to not being able to add to env
Date: Sun, 09 Mar 2025 11:33:58 +0000
Message-ID: <388413.c2708811793@nixpkgs.nixlore.dev>
In-Reply-To: <388413@nixpkgs.nixlore.dev>
References: <388413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/388413#issuecomment-2708811793
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a bit sad if Lutris cannot pick the directory from an environment variable.

Nevertheless, please try getting the correct output instead of linking `pkgs.proton-ge-bin`. I believe we called it `steamcompattool` so `pkgs.proton-ge-bin.steamcompattool` might work without errors, although I am not on my main system for a while longer so I haven't tested.
