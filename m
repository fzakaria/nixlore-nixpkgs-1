From: "ma3s7r0" <ma3s7r0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X11 not starting after upgrade to 24.11
Date: Tue, 07 Jan 2025 10:08:52 +0000
Message-ID: <361095.c2574889370@nixpkgs.nixlore.dev>
In-Reply-To: <361095@nixpkgs.nixlore.dev>
References: <361095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361095#issuecomment-2574889370
X-GitHub-Login: ma3s7r0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. Disabling the vmware video driver lets xmonad start but it is unusable - the screen is constantly blinking.
> 2. Disabling 3D acceleration in the VMWare Workstation settings seems to be fixing the issue (presumably GLX is not loaded in that case).

Same issue here, running in virtualbox. Disabling 3d acceleration in VirtualBox made X.org start. Are there any efforts repairing that or is the vmware-implementation broken?
