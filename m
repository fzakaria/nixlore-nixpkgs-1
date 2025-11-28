From: "milanglacier" <milanglacier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~/startwm.sh doesn't override services.xrdp.defaultWindowManager
Date: Fri, 28 Nov 2025 09:14:24 +0000
Message-ID: <372265.c3588487878@nixpkgs.nixlore.dev>
In-Reply-To: <372265@nixpkgs.nixlore.dev>
References: <372265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372265#issuecomment-3588487878
X-GitHub-Login: milanglacier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the benefits of others who come here trying to find out why xrdp would ignore the configuration. `xrdp` and `xrdp-sesman` are not restarted on the configuration switch. They need to be restarted by `systemctl restart xrdp xrdp-sesman`. I wasted so much time before I realized that 😓

even reboot doesn't work. xrdp always uses the /etc/xrdp/startwm.sh.
