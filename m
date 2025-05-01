From: "Juul-Mc-Goa" <Juul-Mc-Goa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mixxx: pin to specific commit (EDIT: update to 2.5.1)
Date: Thu, 01 May 2025 15:49:28 +0000
Message-ID: <403296.c2845109989@nixpkgs.nixlore.dev>
In-Reply-To: <403296@nixpkgs.nixlore.dev>
References: <403296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403296#issuecomment-2845109989
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2.5.1 tag does include the fix. I pushed the update to 2.5.1, the build succeeds, however I haven't tried running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
