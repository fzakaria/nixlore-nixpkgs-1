From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Fri, 25 Apr 2025 08:47:34 +0000
Message-ID: <399404.c2829773058@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2829773058
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be better if dontFixup = true was added to the fetcher by default: fixup phase does the patching of the shebangs, and FODs must never contain nix store paths.

You're totally right, this won't happen for the .zip files, but scripts in git checkouts might be affected.
Included in #401631
