From: "ymarkus" <ymarkus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: mullvad-vpn 2024.6 -> 2024.7
Date: Wed, 06 Nov 2024 10:09:02 +0000
Message-ID: <353798.c2459198753@nixpkgs.nixlore.dev>
In-Reply-To: <353798@nixpkgs.nixlore.dev>
References: <353798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353798#issuecomment-2459198753
X-GitHub-Login: ymarkus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h @Br1ght0ne @AtaraxiaSjel We should maybe look into fixing the issue of having two different packages for the same software. It seems that like every few months, one of the two packages goes out of sync and breaks something. 
@MisileLab can you please send me the part of your config where you configure Mullvad? And any mentions of the package in your config. It is very weird to have it out of sync if you just configure it via module...
This issue was exactly the same, only that here `pkgs.mullvad` was not updated.: #321971
