From: "JonathanBrouwer" <JonathanBrouwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma 6: Application Menu Does not Refresh List when Applications added/removed
Date: Sat, 02 Mar 2024 08:41:46 +0000
Message-ID: <292632.c1974729919@nixpkgs.nixlore.dev>
In-Reply-To: <292632@nixpkgs.nixlore.dev>
References: <292632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292632#issuecomment-1974729919
X-GitHub-Login: JonathanBrouwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me running `xdg-desktop-menu forceupdate` fixes the problem as well, so as a workaround I added that to my rebuild script
