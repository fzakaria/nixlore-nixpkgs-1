From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages_6_10.sysdig
Date: Tue, 23 Jul 2024 12:36:16 +0000
Message-ID: <329233.c2245137260@nixpkgs.nixlore.dev>
In-Reply-To: <329233@nixpkgs.nixlore.dev>
References: <329233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329233#issuecomment-2245137260
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is already fixed upstream in the drivers (https://github.com/falcosecurity/libs/pull/1884) but needs to be added to nixpkgs to fix 6.10-kernel builds.
