From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ferretdb: 1.24.0 -> 2.2.0, init intelrdfpmathlib, init documentdb-ferretdb
Date: Tue, 13 May 2025 12:46:12 +0000
Message-ID: <395216.c2876371660@nixpkgs.nixlore.dev>
In-Reply-To: <395216@nixpkgs.nixlore.dev>
References: <395216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395216#issuecomment-2876371660
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current NixOS module implementation, telemetry is opt-in. There is a clear toggle (visible on search.nixos.org) to activate it. I think it is how it should be. When running things as a NixOS service, there is rarely a good opportunity to prompt the user for their consent to use telemetry, and waiting 1h before sending data (aka the "undecided" default option in ferretdb) doesn't meet the threshold for user consent according to me.
