From: "MithicSpirit" <MithicSpirit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl soft-reboot` doesnt work
Date: Mon, 17 Aug 2026 13:17:36 +0000
Message-ID: <341564.c5316582622@nixpkgs.nixlore.dev>
In-Reply-To: <341564@nixpkgs.nixlore.dev>
References: <341564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341564#issuecomment-5316582622
X-GitHub-Login: MithicSpirit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not following at all. How are you using soft-reboot to test out new generations?   There is no behavior implemented today to allow that

`sudo nixos-rebuild test && sudo systemctl soft-reboot` seems to be working fine for me.
