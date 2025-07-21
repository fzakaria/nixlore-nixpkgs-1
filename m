From: "jalil-salame" <jalil-salame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuned: init at 2.25.1
Date: Mon, 21 Jul 2025 08:37:12 +0000
Message-ID: <357480.r3037059383@nixpkgs.nixlore.dev>
In-Reply-To: <357480@nixpkgs.nixlore.dev>
References: <357480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357480#pullrequestreview-3037059383
X-GitHub-Login: jalil-salame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

TuneD should conflict with `power-profiles-daemon`: https://wiki.archlinux.org/title/CPU_frequency_scaling#tuned
