From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sourcegraph amp cli: init at 0.0.17
Date: Wed, 14 May 2025 11:07:01 +0000
Message-ID: <406949.c2879777485@nixpkgs.nixlore.dev>
In-Reply-To: <406949@nixpkgs.nixlore.dev>
References: <406949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406949#issuecomment-2879777485
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

apparently we don't need to add to top-level, `nix build .#amp-cli` works just fine (assuming unfree is enabled). :+1:
