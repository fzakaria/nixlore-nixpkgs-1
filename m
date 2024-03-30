From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Authy
Date: Sat, 30 Mar 2024 18:00:17 +0000
Message-ID: <300252.c2028390292@nixpkgs.nixlore.dev>
In-Reply-To: <300252@nixpkgs.nixlore.dev>
References: <300252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300252#issuecomment-2028390292
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that Twilio have deprecated the desktop apps. 
[Their announcement](https://www.twilio.com/en-us/changelog/end-of-life--eol--of-twilio-authy-desktop-apps).

Looking on [Snapcraft](https://snapcraft.io/search?q=authy) it seems that they have pulled the snap from Snapcraft.
It also seems that the Flatpak has been removed. See [here](https://github.com/flathub/com.authy.Authy) and [here](https://flathub.org/apps/search?q=authy).
