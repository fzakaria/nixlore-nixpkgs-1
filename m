From: "twitchyliquid64" <twitchyliquid64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable log upload by default
Date: Sat, 28 Oct 2023 19:27:38 +0000
Message-ID: <263717.c1783903764@nixpkgs.nixlore.dev>
In-Reply-To: <263717@nixpkgs.nixlore.dev>
References: <263717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263717#issuecomment-1783903764
X-GitHub-Login: twitchyliquid64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a tailscalar I’m biased, I’ve definitely seen my share of support tickets that have had logging disabled such that frustrates the interaction, not to mention an extra round trip to enable logging isn’t free (context switching).

Given my bias, I’ll let other maintainers decide if the default should be on or off.
