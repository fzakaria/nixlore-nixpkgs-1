From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vanta: init
Date: Mon, 02 Sep 2024 07:42:47 +0000
Message-ID: <338387.c2324036487@nixpkgs.nixlore.dev>
In-Reply-To: <338387@nixpkgs.nixlore.dev>
References: <338387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338387#issuecomment-2324036487
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I'll have to ask again; there are 3 logical steps I see:
1. `vanta-agent` package
2. `vanta` systemd service module
3. systemd hardening

how should I group this work? a single PR with all three? one PR for `vanta-package` and one for the hardened service? one for each?
