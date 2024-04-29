From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: avoid expensive mypy builds on configuration changes
Date: Mon, 29 Apr 2024 13:17:31 +0000
Message-ID: <306339.c2082721708@nixpkgs.nixlore.dev>
In-Reply-To: <306339@nixpkgs.nixlore.dev>
References: <306339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306339#issuecomment-2082721708
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would not worry then, this PR changed the way the systemd-boot backend is handled, nvd is seeing it.
