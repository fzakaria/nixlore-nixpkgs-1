From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plant-it: init at 0.10.0
Date: Sun, 04 May 2025 18:08:35 +0000
Message-ID: <404158.rc2072675450@nixpkgs.nixlore.dev>
In-Reply-To: <404158.r2813527967@nixpkgs.nixlore.dev>
References: <404158@nixpkgs.nixlore.dev> <404158.r2813527967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404158#discussion_r2072675450
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plant-it/frontend.nix b/pkgs/by-name/pl/plant-it/frontend.nix

To make downstream overlaying easier, you may want to consider splitting this into a separate package that inherits the `src` and `version` attributes from the main `plant-it` package.
