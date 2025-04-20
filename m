From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] postgresqlPackages: add "asserts" option to postgresqlTestExtensions
Date: Sun, 20 Apr 2025 21:28:47 +0000
Message-ID: <398205.r2780335443@nixpkgs.nixlore.dev>
In-Reply-To: <398205@nixpkgs.nixlore.dev>
References: <398205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398205#pullrequestreview-2780335443
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The removed VM tests need to be removed from `nixos/tests/postgresql/default.nix`.

Other than that, I do think it's a step into the right direction (when having more tests we'll see if we need more), so I'd merge after that is resolved.
