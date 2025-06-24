From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pve-tool: init at 0.1.2
Date: Tue, 24 Jun 2025 18:16:07 +0000
Message-ID: <415563.c3001448730@nixpkgs.nixlore.dev>
In-Reply-To: <415563@nixpkgs.nixlore.dev>
References: <415563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415563#issuecomment-3001448730
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think that this package is too new ([initial commit](https://github.com/liberodark/pve-tool/commit/ee519d123beb484fef89e04ba2a216ca51dd8818) is less than 48 hours old). We should wait for either some longevity and/or some evidence of a user base.

I don't think age has much to do with tool adoption.  In this case, I'd lean towards merging because there is no tool in nixpkgs providing similar functionality, and managing VM snapshots seems like a common need for administrators of virtualization clusters.

@GaetanLepage, why did you remove the backport tag?  The change is [release-acceptable], being a new package it cannot break backwards-compatibility.

[release-acceptable]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases
