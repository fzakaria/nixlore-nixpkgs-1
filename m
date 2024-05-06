From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd-confinement: support ProtectSystem=/DynamicUser=
Date: Mon, 06 May 2024 13:18:50 +0000
Message-ID: <289593.r2040766756@nixpkgs.nixlore.dev>
In-Reply-To: <289593@nixpkgs.nixlore.dev>
References: <289593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289593#pullrequestreview-2040766756
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@ju1m: Implemented the suggested changes (`ReadOnlyPaths = [ "+/" ]`) and rebased against `master`. Please review and let me know if the implemented changes are fine.

Reviewed-by: aszlig <aszlig@users.noreply.github.com>
