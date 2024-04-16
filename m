From: "vifino" <vifino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Enable P2P DMA, NVMe Target Passthrough, Fabrics In-Band Auth and TCP TLS.
Date: Tue, 16 Apr 2024 13:13:32 +0000
Message-ID: <293302.c2059063683@nixpkgs.nixlore.dev>
In-Reply-To: <293302@nixpkgs.nixlore.dev>
References: <293302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293302#issuecomment-2059063683
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@K900 Changed back to master, anything else I can do to get this merged soon?
Since it seems very unlikely this breaks anything, any chance for a backport as well?

The NVMe-oF parts hinder my development/CI a bit for https://github.com/vifino/nvmetcfg and the P2PDMA enablement should increase performance in some situations.
