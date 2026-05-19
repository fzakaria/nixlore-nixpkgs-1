From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sweethome3d.*: opengl issue
Date: Tue, 19 May 2026 12:00:56 +0000
Message-ID: <303646.c4487503799@nixpkgs.nixlore.dev>
In-Reply-To: <303646@nixpkgs.nixlore.dev>
References: <303646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303646#issuecomment-4487503799
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same issue here, but the solution for me was changing `sun.java2d.opengl` from `true` to `false` in `/usr/bin/sweethome3d`.
> 
> I also use a `raspberry pi 5` but on `debian trixie`, I think this is relative to video core GPU.
> 
> The caveat is performance impact of the change.

can confirm this behavior on my rpi5 as well
