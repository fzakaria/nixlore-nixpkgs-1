From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: limit installer iso binary bootstraps
Date: Tue, 03 Jun 2025 21:30:36 +0000
Message-ID: <413539.c2937256273@nixpkgs.nixlore.dev>
In-Reply-To: <413539@nixpkgs.nixlore.dev>
References: <413539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413539#issuecomment-2937256273
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure we want this. Why are some non-source packages allowable for the ISO but others aren't? The fact that we need a list of exceptions is evidence that it's not a good default at all. I think I'd rather reject this PR altogether unless better reasoning is provided.

Oh, ideally I'd say we'd not want any non-source packages for the installation media, perhaps excluding firmware and the most minimal bootstraps. Clearly we're not there today - while we fix those, having the allowlist here would at least help us avoid unintentional regressions in this area.
