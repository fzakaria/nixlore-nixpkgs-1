From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_24.05_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Mon, 15 Apr 2024 16:50:23 +0000
Message-ID: <303286.c2057368168@nixpkgs.nixlore.dev>
In-Reply-To: <303286@nixpkgs.nixlore.dev>
References: <303286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303286#issuecomment-2057368168
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regarding Nix, we plan on releasing 2.22 next week, and we'd like to have that be the version included in NixOS 24.05

I don't think this is a good idea personally, nix releases historically need time to bake, perhaps like a month of being the unstable to knock out the regressions not caught by people running the development branch (does anyone do that?), and it's too late in the release cycle to make that happen imo.
