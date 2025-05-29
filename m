From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.nvidiaPackages.latest: 565.77 -> 575.57.08
Date: Thu, 29 May 2025 19:38:46 +0000
Message-ID: <412157.c2920395076@nixpkgs.nixlore.dev>
In-Reply-To: <412157@nixpkgs.nixlore.dev>
References: <412157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412157#issuecomment-2920395076
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the non-open driver is also affected by #411829, so that fix is required for this update to work on linux 6.15
