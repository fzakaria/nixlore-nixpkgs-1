From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace broken udev paths with systemd
Date: Tue, 21 Nov 2023 13:45:19 +0000
Message-ID: <268718.c1820955274@nixpkgs.nixlore.dev>
In-Reply-To: <268718@nixpkgs.nixlore.dev>
References: <268718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268718#issuecomment-1820955274
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @NixOS/systemd

Also I believe the `${config.systemd.package}/bin/udevadm` is uncontroversial, we can get that in first.
