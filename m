From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] systemd: 255.9 -> 256.2
Date: Wed, 19 Jun 2024 14:59:39 +0000
Message-ID: <307068.c2178921045@nixpkgs.nixlore.dev>
In-Reply-To: <307068@nixpkgs.nixlore.dev>
References: <307068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307068#issuecomment-2178921045
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds and installs with systemd.package but doesn't find my boot device

Please try with `boot.initrd.systemd.enable = true;`.  As you can see in the rest of the thread;  scripted initrd is currently broken due to it not finding `kmod`. We're trying to come up with a fix.
