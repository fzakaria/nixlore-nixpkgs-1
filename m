From: "proski" <proski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ~/startwm.sh doesn't override services.xrdp.defaultWindowManager
Date: Sat, 17 May 2025 17:42:07 +0000
Message-ID: <372265.c2888509406@nixpkgs.nixlore.dev>
In-Reply-To: <372265@nixpkgs.nixlore.dev>
References: <372265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/372265#issuecomment-2888509406
X-GitHub-Login: proski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the benefits of others who come here trying to find out why xrdp would ignore the configuration. `xrdp` and `xrdp-sesman` are not restarted on the configuration switch. They need to be restarted by `systemctl restart xrdp xrdp-sesman`.
I wasted so much time before I realized that 😓
