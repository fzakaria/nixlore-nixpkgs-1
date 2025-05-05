From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spicedb-zed: 0.27.0 -> 0.30.2
Date: Mon, 05 May 2025 19:11:10 +0000
Message-ID: <404447.c2852072426@nixpkgs.nixlore.dev>
In-Reply-To: <404447@nixpkgs.nixlore.dev>
References: <404447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404447#issuecomment-2852072426
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~I need to fix the checkPhase. It looks like shell color escape sequences are causing diffs in the unit tests~
fixed in https://github.com/NixOS/nixpkgs/pull/404447/commits/b09bc4708a13b75cbcb4d80abaa0e9f348c7fdfe
