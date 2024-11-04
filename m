From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE/SDDM fails to start on NVIDIA proprietary driver v560.35.03 + Kernel 6.11.0 (Could not initialize egl/EGL not available)
Date: Mon, 04 Nov 2024 22:25:01 +0000
Message-ID: <344167.c2455827169@nixpkgs.nixlore.dev>
In-Reply-To: <344167@nixpkgs.nixlore.dev>
References: <344167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344167#issuecomment-2455827169
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can also confirm this on Kernel 6.11.5.
Troubles first began on 6.11, went away when we had to upgrade to 6.11.
Switching to the drivers beta branch fixed them for us again.
