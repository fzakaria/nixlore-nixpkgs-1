From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Fri, 17 May 2024 16:34:00 +0000
Message-ID: <312452.c2117967571@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2117967571
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on NixOS unstable, here's my config (https://github.com/JohnRTitor/nix-conf), you might want to use the search functionality if you look for something there.
I am not particularly sure what is causing this though.

If I type the command in the terminal like this, it works: 
```bash
/nix/store/hragmx5p3izmwinv4441hj5706sxy4xs-gzip-1.13/bin/gzip -d -c /etc/kbd/keymaps/i386/qwerty/us.map.gz
```
