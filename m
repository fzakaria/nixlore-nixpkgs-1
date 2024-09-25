From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: allow interval to be list of strings
Date: Wed, 25 Sep 2024 06:07:04 +0000
Message-ID: <344355.c2373109239@nixpkgs.nixlore.dev>
In-Reply-To: <344355@nixpkgs.nixlore.dev>
References: <344355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344355#issuecomment-2373109239
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there perhaps a way for one module to inspect the types set for an option by another module? That way we could avoid the redundancy and potential divergence here, as `interval` is really just an alias for the generated `startAt` option on the systemd service.
