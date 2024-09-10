From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Tue, 10 Sep 2024 02:27:10 +0000
Message-ID: <336646.c2339484896@nixpkgs.nixlore.dev>
In-Reply-To: <336646@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#issuecomment-2339484896
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The linting situation here is rather unfortunate. It appears that the style currently produced by `nixpkgs#nixfmt-classic`  is rejected by the linter. As is the style produced by `nixpkgs#nixpkgs-fmt`. It appears `nixpkgs#nixfmt-rfc-style` is the right incantation.
