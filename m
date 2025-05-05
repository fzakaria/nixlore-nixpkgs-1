From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] healthchecks: preserve `packageOverrides` for `python3` in the `<pkg>.override` interface
Date: Mon, 05 May 2025 03:20:57 +0000
Message-ID: <404227.c2849808953@nixpkgs.nixlore.dev>
In-Reply-To: <404227@nixpkgs.nixlore.dev>
References: <404227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404227#issuecomment-2849808953
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want this pattern it should go into the documentation while explaining its benefits.

If we also want this package fixed (#401010) then we should apply the necessary override to the package in nixpkgs.
