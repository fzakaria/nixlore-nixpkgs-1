From: "isiko" <isiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipewire Microphone detected but no Sound recieved
Date: Wed, 17 Jan 2024 13:42:23 +0000
Message-ID: <271847.c1895839511@nixpkgs.nixlore.dev>
In-Reply-To: <271847@nixpkgs.nixlore.dev>
References: <271847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271847#issuecomment-1895839511
X-GitHub-Login: isiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I also had to delete `~/.config/systemd/` as my pipewire and wireplumber service files were for some odd reason 0 bytes

That might have fixed it for me, at least my internal mic now gives me sounds. I'm currently not home, but will update when I get home and can test with my USB Mic.
