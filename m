From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libpq: init at 17.2
Date: Thu, 12 Dec 2024 08:38:50 +0000
Message-ID: <359659.r2498338006@nixpkgs.nixlore.dev>
In-Reply-To: <359659@nixpkgs.nixlore.dev>
References: <359659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359659#pullrequestreview-2498338006
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cross-compiles from `aarch64-darwin` -> `aarch64-linux`/`x86_64-linux` perfectly, compared to `postgresql.lib` which is failing again.

I think this is a huge improvement for reasons mentioned in https://github.com/NixOS/nixpkgs/issues/61580#issuecomment-2381375407. Both for sustainability by reducing the number of unnecessary rebuilds and reducing complexity when cross-compiling or statically linking.

Reviewed-by: szlend <szlend@users.noreply.github.com>
