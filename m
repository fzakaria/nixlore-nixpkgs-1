From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtpms: 0.10.0 -> 0.10.1
Date: Wed, 11 Jun 2025 13:36:50 +0000
Message-ID: <415663.c2962751306@nixpkgs.nixlore.dev>
In-Reply-To: <415663@nixpkgs.nixlore.dev>
References: <415663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415663#issuecomment-2962751306
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stefanberger/libtpms@37779b49995d00fc5aa64cb75b3ebc68b8a0014a is the first bad commit

Given that this is evidently a breaking change, I think the backport to 25.05 should be reverted, and the security fixes fetchpatched for stable.
