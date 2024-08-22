From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pict-rs_0_3: drop
Date: Thu, 22 Aug 2024 06:00:46 +0000
Message-ID: <336077.c2303848105@nixpkgs.nixlore.dev>
In-Reply-To: <336077@nixpkgs.nixlore.dev>
References: <336077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336077#issuecomment-2303848105
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think 0.4 also use PICTRS__SERVER__ADDRESS. At least it doesn’t crash with ``systemd.services.pict-rs.environment.PICTRS__SERVER__ADDR = pkgs.lib.mkForce null;``. It has migrated well (and is properly the image as expected). I have to go to work now, so won’t check more than that. I’ve now returned to 0.5.0, and it’s own migration seems to go well.
