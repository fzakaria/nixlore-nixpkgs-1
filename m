From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: 1.42.4 -> 1.43.0
Date: Sat, 28 Oct 2023 22:33:04 +0000
Message-ID: <262517.c1783934309@nixpkgs.nixlore.dev>
In-Reply-To: <262517@nixpkgs.nixlore.dev>
References: <262517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262517#issuecomment-1783934309
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi, the new plugin systemd-journal is not build with this upgrade to 1.43.0:
> 
> ```
> [nix-shell:~]$ ls -al /nix/store/acx28722qhfa0p2a4is3jkk1npaix8x9-netdata-1.43.0/libexec/netdata/plugins.d | grep plugin
> -r-xr-xr-x 2 root root 704344 janv.  1  1970 apps.plugin.org
> -r-xr-xr-x 2 root root  20763 janv.  1  1970 charts.d.plugin
> -r-xr-xr-x 2 root root 610392 janv.  1  1970 debugfs.plugin
> -r-xr-xr-x 2 root root 623592 janv.  1  1970 freeipmi.plugin.org
> lrwxrwxrwx 3 root root     83 janv.  1  1970 go.d.plugin -> /nix/store/13y888k3xxa2ynq08sz0kxwd499wrchz-netdata-go-plugins-0.56.3/bin/godplugin
> -r-xr-xr-x 2 root root   6085 janv.  1  1970 ioping.plugin
> -r-xr-xr-x 2 root root 610480 janv.  1  1970 nfacct.plugin
> -r-xr-xr-x 2 root root 611256 janv.  1  1970 perf.plugin.org
> -r-xr-xr-x 2 root root  27613 janv.  1  1970 python.d.plugin
> -r-xr-xr-x 2 root root 599976 janv.  1  1970 slabinfo.plugin.org
> ```
> 
> There is no systemd journal plugin. [learn.netdata.cloud/docs/logs/systemd-journal](https://learn.netdata.cloud/docs/logs/systemd-journal/)
> 
> This is normal, or may I have to open a issue ?

You can open an issue, but if you can send a PR, that would solve the issue much faster. I do not have a lot of time those days. I am planning to add the sd-journal feature but it's not high priority for me.
