From: "YashSonawane04" <YashSonawane04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MPD not running
Date: Tue, 16 Apr 2024 12:36:50 +0000
Message-ID: <304282.c2058988195@nixpkgs.nixlore.dev>
In-Reply-To: <304282@nixpkgs.nixlore.dev>
References: <304282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304282#issuecomment-2058988195
X-GitHub-Login: YashSonawane04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your assistance.

The problem was with my configuration.nix file. Where I had this declaration :
> services.mpd.user = "userRunningPipeWire";

which I didn't changed with my user name.
Sorry for inconvenience.
