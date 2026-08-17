From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `sudo systemctl soft-reboot` doesnt work
Date: Mon, 17 Aug 2026 12:55:02 +0000
Message-ID: <341564.c5316327583@nixpkgs.nixlore.dev>
In-Reply-To: <341564@nixpkgs.nixlore.dev>
References: <341564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341564#issuecomment-5316327583
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I rely on soft-reboot not requiring me to use nixos-rebuild boot. I use it to test out new generations without committing them to my boot entries. It would be fine for me if soft-reboot used the generation from either nixos-rebuild test or nixos-rebuild boot, based on which was most recently used (this boot).

I am not following at all. How are you using soft-reboot to test out new generations?   There is no behavior implemented today to allow that
