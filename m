From: "wrmilling" <wrmilling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] legcord: 1.0.8 -> 1.1.0, electron_32 -> electron_34
Date: Mon, 10 Mar 2025 20:26:46 +0000
Message-ID: <383696.c2711744272@nixpkgs.nixlore.dev>
In-Reply-To: <383696@nixpkgs.nixlore.dev>
References: <383696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383696#issuecomment-2711744272
X-GitHub-Login: wrmilling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Question wouldn't of this needed something similar done to the `vesktop` derivative since `legcord` is using `venmic` now? Wouldn't this require the use of `autoPatchelfHook`?

Possibly, I do not daily drive my ARM64 laptop anymore and my limited manual testing for this release did not show any glaring issues with screen sharing / audio. Have you seen any problems with audio while screen sharing on 1.1.0?
