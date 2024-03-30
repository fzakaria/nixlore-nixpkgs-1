From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Sat, 30 Mar 2024 09:38:01 +0000
Message-ID: <279789.c2027992659@nixpkgs.nixlore.dev>
In-Reply-To: <279789@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2027992659
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has stopped working for me since the recent commits. I've been trying to get it working all day.
> 
> [drm] _ERROR_ [CONNECTOR:93:DP-1] Requesting EDID firmware "edid/edid.bin" failed (err=-22)

Can you paste the whole configuration responsible for EDID? Including registration of edid files and their usage on kernel commandline?
