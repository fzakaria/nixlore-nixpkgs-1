From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Tue, 04 Jun 2024 08:54:54 +0000
Message-ID: <314440.c2146975528@nixpkgs.nixlore.dev>
In-Reply-To: <314440@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#issuecomment-2146975528
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `externalAddress` setting is currently not automatically set and merged into the config, when activating the radicle-httpd service (as can be seen in the test). This will break the service for unsuspecting users. You could add the `externalAddress` option again to `settings` and make it read-only, such that it is always consistent with the module options and still inspectable via `settings`.
