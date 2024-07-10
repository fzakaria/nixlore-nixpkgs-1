From: "HurricanePootis" <HurricanePootis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdevil: build with ddcutil support
Date: Wed, 10 Jul 2024 05:54:23 +0000
Message-ID: <325966.c2219620444@nixpkgs.nixlore.dev>
In-Reply-To: <325966@nixpkgs.nixlore.dev>
References: <325966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325966#issuecomment-2219620444
X-GitHub-Login: HurricanePootis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're talking about previous KDE versions, at least starting with version 6.0, KDE has refined their approach to using libddcutil as explained in [this blog](Starting with Plasma 6.0.4, our DDC/CI code was restructured so that a monitor is only hogged for the short time it takes to change the brightness. ddcutil works again as intended in a Plasma session.) here. Furthermore, distros like Arch have enabled ddcutil as of recent, and everything seems to be fine now.

If not enabled by default, could an module be made for users who want and have tested ddc on their system?
