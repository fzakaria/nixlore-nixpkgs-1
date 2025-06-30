From: "Izder456" <Izder456@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] exfetch: init at 1.3.5
Date: Mon, 30 Jun 2025 19:33:03 +0000
Message-ID: <420636.c3020457660@nixpkgs.nixlore.dev>
In-Reply-To: <420636@nixpkgs.nixlore.dev>
References: <420636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420636#issuecomment-3020457660
X-GitHub-Login: Izder456
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Upstream software dev here.

exfetch does *not* support OS X, so could this package disable attempts to build on darwin? I'm seeing its failing that CI check, as expected.

I'm not a nix user so IDK how to do this, just reporting a regression I noticed.
