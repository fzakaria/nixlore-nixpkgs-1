From: "zalphoid" <zalphoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: WakeOnLan dependency on systemd.network is not clear to users
Date: Mon, 16 Dec 2024 20:53:02 +0000
Message-ID: <323956.c2546732223@nixpkgs.nixlore.dev>
In-Reply-To: <323956@nixpkgs.nixlore.dev>
References: <323956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323956#issuecomment-2546732223
X-GitHub-Login: zalphoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's interesting, it might be worth checking to see if there were any changes to how WOL works but for me this was working fine back around 21.05 and then all of a sudden stopped working. Other than finding that it seems it requires the system to be using `systemd.network` I've just been too lazy to implement a new solution. I might give that a go if I have time this winter break.
