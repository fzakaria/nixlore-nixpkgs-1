From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gekko: init at 1.0.6
Date: Tue, 14 Nov 2023 18:13:16 +0000
Message-ID: <267470.r1730414687@nixpkgs.nixlore.dev>
In-Reply-To: <267470@nixpkgs.nixlore.dev>
References: <267470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267470#pullrequestreview-1730414687
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey, currently your package isn't included anywhere, and thus won't be build. You must add it to `pkgs/top-level/python-packages.nix`.
