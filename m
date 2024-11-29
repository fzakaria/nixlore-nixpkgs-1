From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: don't preserve ownership information in `defaultUnpack` hook
Date: Fri, 29 Nov 2024 09:11:52 +0000
Message-ID: <359873.r2469432792@nixpkgs.nixlore.dev>
In-Reply-To: <359873@nixpkgs.nixlore.dev>
References: <359873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359873#pullrequestreview-2469432792
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Can you explain your use-case for this change? Are you actually creating build sandboxes on NFS or do you need this for manually running `unpackPhase` while working on certain packages?
