From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pgadmin4: 8.3 -> 8.4, jsonformatter init at 0.3.2
Date: Sun, 17 Mar 2024 12:00:10 +0000
Message-ID: <295860.r1941450157@nixpkgs.nixlore.dev>
In-Reply-To: <295860@nixpkgs.nixlore.dev>
References: <295860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295860#pullrequestreview-1941450157
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, tests are passing and I played a bit with `pgadmin4-desktopmode` with no issue.

Result of `nixpkgs-review pr 295860` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python311Packages.jsonformatter
- python311Packages.jsonformatter.dist
- python312Packages.jsonformatter
- python312Packages.jsonformatter.dist

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
