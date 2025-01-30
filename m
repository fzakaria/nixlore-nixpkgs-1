From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turn-rs: 3.2.0 -> 3.3.2
Date: Thu, 30 Jan 2025 14:58:13 +0000
Message-ID: <370793.c2624728685@nixpkgs.nixlore.dev>
In-Reply-To: <370793@nixpkgs.nixlore.dev>
References: <370793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370793#issuecomment-2624728685
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tag seems to have stopped existing in between this PR being merged and Hydra trying to fetch it. Proposed revert in https://github.com/NixOS/nixpkgs/pull/378002 so the package is actually buildable.
