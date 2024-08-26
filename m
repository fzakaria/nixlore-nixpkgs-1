From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/etc: system.etc.overlay.enable make system unable to login after reboot
Date: Mon, 26 Aug 2024 15:40:56 +0000
Message-ID: <337226.c2310511255@nixpkgs.nixlore.dev>
In-Reply-To: <337226@nixpkgs.nixlore.dev>
References: <337226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337226#issuecomment-2310511255
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would it enough to move passwd+shadow from current /etc to /.rw-etc/upper?

You can try that but it's hard to predict (even for me when I moved to the overlay etc) what state you have lying around that you need to transfer.

It's generally not a bad idea though to set you users passwords via `hashedPassword`.
