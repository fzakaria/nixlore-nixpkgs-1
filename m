From: "cjshearer" <cjshearer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ytmdesktop: fix desktop file, removed unused stuff
Date: Thu, 11 Jul 2024 13:37:59 +0000
Message-ID: <326284.r2171932184@nixpkgs.nixlore.dev>
In-Reply-To: <326284@nixpkgs.nixlore.dev>
References: <326284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326284#pullrequestreview-2171932184
X-GitHub-Login: cjshearer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for catching that.

A question, given we're fetching from a github release, does the nix-updater script work out-of-the-box, or does this package just have no auto updater?

Result of `nixpkgs-review pr 326284` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- ytmdesktop

Reviewed-by: cjshearer <cjshearer@users.noreply.github.com>
