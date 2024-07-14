From: "xddxdd" <xddxdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-netlogd: init at 1.4.2
Date: Sun, 14 Jul 2024 04:34:46 +0000
Message-ID: <321618.c2227192540@nixpkgs.nixlore.dev>
In-Reply-To: <321618@nixpkgs.nixlore.dev>
References: <321618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321618#issuecomment-2227192540
X-GitHub-Login: xddxdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package generates a `systemd-netlogd.service` in `$out/system` folder. I suggest moving it to `$out/etc/systemd/system` so it can be picked up when using `systemd.packages = with pkgs; [ systemd-netlogd ];`
