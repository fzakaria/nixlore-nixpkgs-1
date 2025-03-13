From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electron{,-bin}: add direct support for the NIXOS_OZONE_WL env var, remove treewide duplication
Date: Thu, 13 Mar 2025 10:42:55 +0000
Message-ID: <388063.c2720791362@nixpkgs.nixlore.dev>
In-Reply-To: <388063@nixpkgs.nixlore.dev>
References: <388063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388063#issuecomment-2720791362
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Smoketested some apps (e.g. element-desktop).
They seemed to function identically before and after this change.

I was a bit worried about this change no longer enabling package maintainers to decide if they want to respect this env-var, but then I realized something amusing:
they can just `--set NIXOS_OZONE_WL 0` in the package's electron-wrapper-wrapper.
