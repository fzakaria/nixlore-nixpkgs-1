From: "bbbenji" <bbbenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filezilla: 3.66.4 -> 3.66.5
Date: Wed, 12 Jun 2024 07:42:32 +0000
Message-ID: <294481.c2162326713@nixpkgs.nixlore.dev>
In-Reply-To: <294481@nixpkgs.nixlore.dev>
References: <294481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294481#issuecomment-2162326713
X-GitHub-Login: bbbenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3 months later, I finally figured it out. My nixpkgs' refs were pinned to specific commits in flake.lock. I had to run `nix flake update` and then rebuild.
