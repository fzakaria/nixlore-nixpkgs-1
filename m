From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcanberra: enable systemd support
Date: Tue, 09 Jul 2024 15:21:41 +0000
Message-ID: <322776.c2218006465@nixpkgs.nixlore.dev>
In-Reply-To: <322776@nixpkgs.nixlore.dev>
References: <322776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322776#issuecomment-2218006465
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like CI is failing on aarch64-darwin; do you know what the unexpected EOF error means? Or is that the logger itself failing?

The build has either been cancelled or the machine has died/rebooted. Your changes shouldn't influce the darwin builds.
