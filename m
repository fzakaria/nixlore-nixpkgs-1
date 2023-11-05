From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wiremock: 2.35.0 -> 3.2.0
Date: Sun, 05 Nov 2023 12:39:35 +0000
Message-ID: <265202.r1713977635@nixpkgs.nixlore.dev>
In-Reply-To: <265202@nixpkgs.nixlore.dev>
References: <265202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265202#pullrequestreview-1713977635
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the following locally:

* `nix run .#wiremock`
* `nix-shell maintainers/scripts/update.nix --argstr package wiremock`


Both work well :+1: Thanks for the update, the updateScript and adding yourself as maintainer. I didn't know about `gitUpdater` and `changelog`, nice. Moving to `by-name` also looks good :+1: All-round good changes.

Reviewed-by: bobvanderlinden <bobvanderlinden@users.noreply.github.com>
