From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] signal-desktop: 7.4.0 -> 7.5.1; signal-desktop-beta: 7.3.0-beta.1 -> 7.6.0-beta.3
Date: Wed, 24 Apr 2024 14:07:36 +0000
Message-ID: <305793.c2075040363@nixpkgs.nixlore.dev>
In-Reply-To: <305793@nixpkgs.nixlore.dev>
References: <305793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305793#issuecomment-2075040363
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally when we're doing backports that jump multiple versions we cherry-pick each bump commit separately in series. This way we end up with a much clearer result.
