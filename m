From: "sefidel" <sefidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/draupnir: init, nixosTests.draupnir: init
Date: Fri, 23 May 2025 04:52:21 +0000
Message-ID: <400194.c2903258256@nixpkgs.nixlore.dev>
In-Reply-To: <400194@nixpkgs.nixlore.dev>
References: <400194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400194#issuecomment-2903258256
X-GitHub-Login: sefidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We probably need a way to securely provide the `synapseHTTPAntispam.authorization` value for configuring some of the antispam protections (some option like `accessTokenFile`)
