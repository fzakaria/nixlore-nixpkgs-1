From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logiops: 0.2.3 -> 0.3.3
Date: Sun, 03 Mar 2024 20:47:25 +0000
Message-ID: <289701.c1975321258@nixpkgs.nixlore.dev>
In-Reply-To: <289701@nixpkgs.nixlore.dev>
References: <289701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289701#issuecomment-1975321258
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately this did break my current system with my old nixos/logiops PR on top, i hope your new module fixes it all up! (: 
```
Mar 03 22:09:07 cookiemonster systemd[1]: logid.service: Deactivated successfully.
Mar 03 22:45:40 cookiemonster systemd[1]: Started Logitech Configuration Daemon.
Mar 03 22:45:40 cookiemonster logid[4121400]: [INFO] Detected receiver at /dev/hidraw6
Mar 03 22:45:40 cookiemonster systemd[1]: logid.service: Deactivated successfully.
```

(it works with `pkgs.logiops_0_2_3` though, so it's quite acceptable)
