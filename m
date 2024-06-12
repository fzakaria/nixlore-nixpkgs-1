From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.20 -> 3.0.21, add maintainer
Date: Wed, 12 Jun 2024 15:27:36 +0000
Message-ID: <319262.c2163326328@nixpkgs.nixlore.dev>
In-Reply-To: <319262@nixpkgs.nixlore.dev>
References: <319262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319262#issuecomment-2163326328
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. nix-update-script does not work?

No: `nix_update.errors.VersionError: Please specify the version. We can only get the latest version from codeberg/crates.io/gitea/github/gitlab/notabug/pypi/savannah/sourcehut/rubygems projects right now`

>     2. can't ryanbot catch this automatically? what's going on?

fetchpatch: https://github.com/nix-community/nixpkgs-update/issues/427

I think I will defer writing an update script until getting a response on that, since this issue probably affects quite a lot of packages.
