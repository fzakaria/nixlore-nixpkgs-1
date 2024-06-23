From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: expose services.xserver.displayManager.importedVariables
Date: Sun, 23 Jun 2024 18:39:13 +0000
Message-ID: <322000.r2134387491@nixpkgs.nixlore.dev>
In-Reply-To: <322000@nixpkgs.nixlore.dev>
References: <322000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322000#pullrequestreview-2134387491
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should also move https://github.com/NixOS/nixpkgs/blob/2a2796c2bc87c5689383217d0a5b1cc293342aae/nixos/modules/services/x11/display-managers/default.nix#L228-L236 to the `default` value in the option definition.
