From: "shanesveller" <shanesveller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: 0.9.20 -> 0.10.0
Date: Mon, 04 Dec 2023 23:03:34 +0000
Message-ID: <272126.c1839682788@nixpkgs.nixlore.dev>
In-Reply-To: <272126@nixpkgs.nixlore.dev>
References: <272126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272126#issuecomment-1839682788
X-GitHub-Login: shanesveller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not able to immediately confirm the update is working as intended. I haven't bisected it further, but my NixOS environment broke for running Logseq somewhere between 2023-11-24 and 2023-12-01, and so my NixOS build using the `nixos-23.11` input is not able to successfully run Logseq, whether or not it includes these changes. I get a miscolored window that doesn't render text or properly display UI elements, but seems to have the correct background and react to some keyboard inputs.

I'll take it out of draft in case a reviewer is not affected by my issues.
