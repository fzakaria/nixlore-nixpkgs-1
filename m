From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cockpit parameter services.cockpit.port is not honored anymore
Date: Fri, 17 Jan 2025 23:25:23 +0000
Message-ID: <371245.c2599366302@nixpkgs.nixlore.dev>
In-Reply-To: <371245@nixpkgs.nixlore.dev>
References: <371245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371245#issuecomment-2599366302
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll see what I can do. I am not that accustomed yet as how to override `nixos/modules/services/monitoring/cockpit.nix` locally to test if the above would work in the config-section (with cfg.port instead of "80").

You can extend the integration test to use a different port then setup the rest of the tests to use the new port.

On bumps I am basically trusting the test, if it's passing there is no reason not to merge basically.

If there is a regression then start changing the tests to catch it and iterate on the package/module to fix it. Tests green, LGTM, merge.
