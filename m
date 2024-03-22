From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 535.154.05 -> 550.67
Date: Fri, 22 Mar 2024 20:53:21 +0000
Message-ID: <297237.c2015892004@nixpkgs.nixlore.dev>
In-Reply-To: <297237@nixpkgs.nixlore.dev>
References: <297237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297237#issuecomment-2015892004
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's something more general. On reboot, `/run/current-system/etc` doesn't match `/etc`. I did also switch to using [`boot.initrd.systemd.root = "gpt-auto";`](https://github.com/NixOS/nixpkgs/pull/282022), and maybe it really messed up the activation.
