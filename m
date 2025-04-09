From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: electron-bin is chronically outdated
Date: Wed, 09 Apr 2025 19:22:16 +0000
Message-ID: <295770.c2790772475@nixpkgs.nixlore.dev>
In-Reply-To: <295770@nixpkgs.nixlore.dev>
References: <295770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295770#issuecomment-2790772475
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: Release wise electron must be treated as rolling release (like chromium/firefox) anyways, because even electron_36 will not be supported for the whole NixOS 25.05 support cycle.
However in the case of electron this is a bit more complicated, since it implies that the updates of all packages that use electron must also be backported throughout the support cycle to keep using a supported electron version.

So there is really no point in interlocking the electron releases in any way with the NixOS Release, and attempting to do so would create the wrong impression that the electron releases at the time of branchoff will be supported for the entirety of the support cycle, which none of them are.
