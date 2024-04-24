From: "willbush" <willbush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "workflows: add concurrency group to check-by-name workflow"
Date: Wed, 24 Apr 2024 01:51:48 +0000
Message-ID: <306430.c2073843959@nixpkgs.nixlore.dev>
In-Reply-To: <306430@nixpkgs.nixlore.dev>
References: <306430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306430#issuecomment-2073843959
X-GitHub-Login: willbush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm maybe it does run after all queued checks complete. Still looking for an example of it being canceled with no other pending checks.
