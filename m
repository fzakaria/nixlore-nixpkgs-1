From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add nodePackages.openapi-typescript
Date: Thu, 06 Nov 2025 04:46:32 +0000
Message-ID: <403154.c3495028815@nixpkgs.nixlore.dev>
In-Reply-To: <403154@nixpkgs.nixlore.dev>
References: <403154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403154#issuecomment-3495028815
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be packaged with the pnpm tooling in nixpkgs instead of with nodePackages, as there is an active effort to remove nodePackages as it is impossible to maintain.

also, why did you change all the other node-packages sets? Those aren't in scope for this PR.
