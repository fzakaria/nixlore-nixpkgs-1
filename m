From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dap: drop
Date: Fri, 09 May 2025 21:21:15 +0000
Message-ID: <405596.r2829698941@nixpkgs.nixlore.dev>
In-Reply-To: <405596@nixpkgs.nixlore.dev>
References: <405596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405596#pullrequestreview-2829698941
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As pointed out by patka, please add a `throw` entry to `aliases.nix`, this is required for all package drops.
