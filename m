From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Unify XP Pen tablet drivers
Date: Thu, 30 Oct 2025 09:20:27 +0000
Message-ID: <277176.c3466860052@nixpkgs.nixlore.dev>
In-Reply-To: <277176@nixpkgs.nixlore.dev>
References: <277176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277176#issuecomment-3466860052
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @sochotnicky, are you still interested in working on this?

In https://github.com/NixOS/nixpkgs/pull/351647 I added a generic/unified derivation for all XP-Pen drivers and made major versions available as `xppen_3` and `xppen_4`. It also has a NixOS module that adds the xppen package as a udev package, which should take care of your TODO.

However the removal of g430 and deco-01-v2 drivers is only done in this PR, after a rebase you could add an alias that points to the unified packages.
