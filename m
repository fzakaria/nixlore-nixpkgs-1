From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tytools: 0.9.8 -> 0.9.9
Date: Wed, 05 Mar 2025 11:00:09 +0000
Message-ID: <385393.c2700579295@nixpkgs.nixlore.dev>
In-Reply-To: <385393@nixpkgs.nixlore.dev>
References: <385393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385393#issuecomment-2700579295
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the requested changes (including the contentious `with lib;` one).

I tested by copying the final patch onto nixos-24.11 and flashing a board with `tyUploader`.

While I wholly agree with the sentiments expressed in #387072, I don't really have enough of a stake in nixpkgs to have an opinion on this, so I just made the requested change here to end the discussion in this PR.  I personally hope the discussion reaches a consensus on the other PR and a style guide is published.
