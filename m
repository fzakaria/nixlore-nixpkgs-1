From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release-lib: add exception to build olm on hydra
Date: Fri, 11 Oct 2024 16:16:32 +0000
Message-ID: <347899.c2407733624@nixpkgs.nixlore.dev>
In-Reply-To: <347899@nixpkgs.nixlore.dev>
References: <347899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347899#issuecomment-2407733624
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we go just with permittedInsecurePackages in pkgs/top-level/release.nix instead?

Do we not want to allow it for every release? There are 7 release files, so I think it makes sense to have a single place where to add exceptions.
