From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Could not start systemd-vconsole-setup.service during boot
Date: Fri, 09 Aug 2024 10:52:59 +0000
Message-ID: <312452.c2277682879@nixpkgs.nixlore.dev>
In-Reply-To: <312452@nixpkgs.nixlore.dev>
References: <312452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312452#issuecomment-2277682879
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done some research and I've found [this issue](https://github.com/systemd/systemd/issues/30501) relevant in my case. On the servers where the error happens I had the `console=` kernel option set as resulted from a `cat /proc/cmdline` because I'had used a generic configuration but the machine doesn't have a serial connected, hence the error.
