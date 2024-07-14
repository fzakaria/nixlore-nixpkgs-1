From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_freeimage_unstable-2021-11-01_=E2=86=92_uns?= =?utf-8?q?table-2023-05-20?=
Date: Sun, 14 Jul 2024 11:20:32 +0000
Message-ID: <298114.c2227309103@nixpkgs.nixlore.dev>
In-Reply-To: <298114@nixpkgs.nixlore.dev>
References: <298114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298114#issuecomment-2227309103
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our position is that freeimage is unmaintainable.

The upstream updates since the version in nixpkgs are basically updates of the bundled libs, which we ~make~ made serious efforts to de-vendor and replace with nixpkgs-versions anyway, so probably wouldn't make any difference to the resulting package.

The vulnerabilities listed in `knownVulnerabilities` are largely *in freeimage code* and I don't see any signs of them having been addressed or even acknowledged by upstream.

From what I can tell, there is no way of providing any package that depends on freeimage in a secure way. Packages that depend on freeimage need to have their upstreams made aware of this so they can stop using it.
