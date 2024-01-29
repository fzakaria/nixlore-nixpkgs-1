From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abseil-cpp_202401: init at 20240116.0
Date: Mon, 29 Jan 2024 21:20:33 +0000
Message-ID: <283956.c1915591990@nixpkgs.nixlore.dev>
In-Reply-To: <283956@nixpkgs.nixlore.dev>
References: <283956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283956#issuecomment-1915591990
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CI _can_ be ignored for that specific check, especially now that I'm still ironing out some bugs (this isn't one, the check legitimately fails). However it would be better if CI was fully green, so doing such refactorings before adding new versions of packages.
