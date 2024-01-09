From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 13:18:24 +0000
Message-ID: <279739.c1883043355@nixpkgs.nixlore.dev>
In-Reply-To: <279739@nixpkgs.nixlore.dev>
References: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739#issuecomment-1883043355
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Disconnecting and reconnecting the display after boot has finished does apply the custom EDID file without logging to journalctl.

I am quite sure it "just works" because on a live system it's available at `ls -la /run/current-system/firmware/edid/` while still missing from initrd (during boot), it gave me quite a headache when originally debugging.
