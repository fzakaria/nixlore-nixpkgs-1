From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] buildGoModule: Use the `env` attribute to pass environment variables
Date: Wed, 18 Dec 2024 12:46:30 +0000
Message-ID: <359641.c2551236310@nixpkgs.nixlore.dev>
In-Reply-To: <359641@nixpkgs.nixlore.dev>
References: <359641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359641#issuecomment-2551236310
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval reports three new evaluation warnings after this change. (They are the warnings I added against the obsolete way of specifying the `CGO_ENABLED` environment variable.) I'll fix those packages before merging this PR.

This also informs us that the GH-Action-based evaluation currently misses the additional warnings generated after the changes.
