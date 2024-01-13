From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.diff-cover: fix to use pyproject
Date: Sat, 13 Jan 2024 15:26:53 +0000
Message-ID: <280752.c1890494316@nixpkgs.nixlore.dev>
In-Reply-To: <280752@nixpkgs.nixlore.dev>
References: <280752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280752#issuecomment-1890494316
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python312.pkgs.diff-cover
@ofborg build python311.pkgs.diff-cover

(Please use `python311Packages` as prefix, because ofBorg ignores `python3Packages`)
