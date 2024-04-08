From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "Unwrap python scripts when building an environment"
Date: Mon, 08 Apr 2024 10:50:27 +0000
Message-ID: <302385.c2042436514@nixpkgs.nixlore.dev>
In-Reply-To: <302385@nixpkgs.nixlore.dev>
References: <302385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302385#issuecomment-2042436514
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If only two packages are broken it might make more sense to workaround the issue and properly fix it?

it is definitely more, i used `git bisect` and determined https://github.com/NixOS/nixpkgs/issues/301498 to  be caused by https://github.com/NixOS/nixpkgs/pull/297628 as well. Its not just xonsh and some libs.
