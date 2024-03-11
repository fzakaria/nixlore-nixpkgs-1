From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix_2_3 fails in test tests/add.sh sometimes
Date: Mon, 11 Mar 2024 08:40:18 +0000
Message-ID: <294433.c1987881757@nixpkgs.nixlore.dev>
In-Reply-To: <294433@nixpkgs.nixlore.dev>
References: <294433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294433#issuecomment-1987881757
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

until the problem is fixed  perhaps disabling the test can be disabled? i seem to hit it frequently when  doing evals on staging.

created PR https://github.com/NixOS/nixpkgs/pull/294932 to disable parallel checking.
