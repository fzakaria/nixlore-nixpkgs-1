From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 530.41.03 -> 545.29.02
Date: Tue, 14 Nov 2023 00:14:04 +0000
Message-ID: <264614.c1809335809@nixpkgs.nixlore.dev>
In-Reply-To: <264614@nixpkgs.nixlore.dev>
References: <264614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264614#issuecomment-1809335809
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > maximum number of X display failures reached: check X server log for errors
> 
> I suspect you'll need to look for those log files for further information.

Having done so; Xorg doesn't write any. I explicitly told it to log to `/home/krutonium/xorg.log`, then `/var/log/xorg.log` just in case it couldn't for permissions reasons; Xorg doesn't seem to run long enough to even create a log file.

On the other hand, SDDM and LightDM both work just fine. Only GDM seems to be killed by this driver.
