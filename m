From: "Sylonin" <Sylonin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc: Failed to create cgroup
Date: Wed, 30 Apr 2025 22:25:32 +0000
Message-ID: <387705.c2843504292@nixpkgs.nixlore.dev>
In-Reply-To: <387705@nixpkgs.nixlore.dev>
References: <387705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387705#issuecomment-2843504292
X-GitHub-Login: Sylonin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you use the mullvad desktop application?

Try `sudo umount /sys/fs/cgroup/net_cls` and then starting the container again. https://discuss.linuxcontainers.org/t/help-help-help-cgroup2-related-issue-on-ubuntu-jammy-with-mullvad-and-privateinternetaccess-vpn/14705/2 for more details
