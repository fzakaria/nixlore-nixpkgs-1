From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: restore local sudo functionality
Date: Tue, 17 Jun 2025 17:47:07 +0000
Message-ID: <416616.r2936563795@nixpkgs.nixlore.dev>
In-Reply-To: <416616@nixpkgs.nixlore.dev>
References: <416616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416616#pullrequestreview-2936563795
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ok, changed my mind about this. I think there isn't many changes here except for renaming the flag, and it will also probably offer a better migration path for `nixos-rebuild-ng` (that already supports `--sudo` flag).

Should also fix https://github.com/NixOS/nixpkgs/issues/417609.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
