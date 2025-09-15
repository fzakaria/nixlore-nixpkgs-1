From: "chetgurevitch" <chetgurevitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: always include util-linux mount
Date: Mon, 15 Sep 2025 01:14:23 +0000
Message-ID: <414391.c3290160790@nixpkgs.nixlore.dev>
In-Reply-To: <414391@nixpkgs.nixlore.dev>
References: <414391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414391#issuecomment-3290160790
X-GitHub-Login: chetgurevitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I believe this is ready for merge, been working for me and a few others for awhile. Currently there are some [unrelated issues](https://github.com/NixOS/nixpkgs/issues/430637) from outdated bcachefs-tools in 25.05 but once 1.25.3 is promoted those will disappear.
