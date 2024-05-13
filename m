From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.gmpy2: fix build failure for python3.12
Date: Mon, 13 May 2024 09:52:34 +0000
Message-ID: <311306.c2107137377@nixpkgs.nixlore.dev>
In-Reply-To: <311306@nixpkgs.nixlore.dev>
References: <311306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311306#issuecomment-2107137377
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg build python3Packages.gmpy2  python312Packages.gmpy2 python3Packages.gmpy2.passthru.tests python312Packages.gmpy2.passthru.tests
