From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: cannot set modified EDID binaries. "Requesting EDID firmware ... failed (err=-2)"
Date: Tue, 09 Jan 2024 10:29:14 +0000
Message-ID: <279739.c1882808300@nixpkgs.nixlore.dev>
In-Reply-To: <279739@nixpkgs.nixlore.dev>
References: <279739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279739#issuecomment-1882808300
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note (for now?) you will need to add `compressFirmware = false;` to `pkgs.runCommandNoCC "edid-custom" {}` to make it work, otherwise it will not be included in initrd.
