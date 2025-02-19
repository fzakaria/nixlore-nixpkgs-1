From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] matrix-synapse: split into multiple packages in by-name
Date: Wed, 19 Feb 2025 18:11:24 +0000
Message-ID: <382659.r2627617181@nixpkgs.nixlore.dev>
In-Reply-To: <382659@nixpkgs.nixlore.dev>
References: <382659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382659#pullrequestreview-2627617181
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This breaks every expression using `matrix-synapse-tools` without providing an upgrade path.

Please add `matrix-synapse-tools` (with contents) to `aliases.nix`.
