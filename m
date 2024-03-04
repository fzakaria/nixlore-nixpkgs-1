From: "MrMonotone" <MrMonotone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Mon, 04 Mar 2024 09:04:17 +0000
Message-ID: <279789.c1976065229@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-1976065229
X-GitHub-Login: MrMonotone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe I have narrowed down the issue. I think it has to deal with having a LUKS partition. I boot my system, load nouveau, black screen, unplug monitor and plug it back in, enter password to decrypt LUKS, Screen comes back on boot. I have to unplug my monitor before entering the password or it does not work. Do you guys have LUKS partitions?
