From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: allow the use of a token file
Date: Sun, 13 Apr 2025 11:20:14 +0000
Message-ID: <392769.c2799912066@nixpkgs.nixlore.dev>
In-Reply-To: <392769@nixpkgs.nixlore.dev>
References: <392769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392769#issuecomment-2799912066
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not too familiar with secrets management tools. But I would think that they all need `--impure`, if you want to hide secrets from your flake repository.
