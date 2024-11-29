From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bombsquad: fix hash mismatch
Date: Fri, 29 Nov 2024 21:11:45 +0000
Message-ID: <360201.c2508667846@nixpkgs.nixlore.dev>
In-Reply-To: <360201@nixpkgs.nixlore.dev>
References: <360201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360201#issuecomment-2508667846
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we reach out to the author of BombSquad to address this concern? It might be worth suggesting avoiding this practice in the future to prevent confusion or potential issues.

Updating a release artifact without changing its version number is considered a bad practice. As package maintainers, this can lead to uncertainty about the integrity of the upstream source and raise concerns about possible tampering.
