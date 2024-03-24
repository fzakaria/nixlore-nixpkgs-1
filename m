From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: remove references to dev outputs
Date: Sun, 24 Mar 2024 21:06:35 +0000
Message-ID: <298685.c2016943189@nixpkgs.nixlore.dev>
In-Reply-To: <298685@nixpkgs.nixlore.dev>
References: <298685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298685#issuecomment-2016943189
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nuke-reference replaces the paths in the file referencing the build time dependencies with fake nix store paths only containing eeeeees.
