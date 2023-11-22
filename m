From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: add libglvnd to rpath
Date: Wed, 22 Nov 2023 21:40:10 +0000
Message-ID: <268715.c1823543581@nixpkgs.nixlore.dev>
In-Reply-To: <268715@nixpkgs.nixlore.dev>
References: <268715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268715#issuecomment-1823543581
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running element-desktop from my branch (that is, https://github.com/NixOS/nixpkgs/pull/268715/commits/c475ac3248877ce62bca18c659c7e9e2f9ee651e) and element-desktop from https://github.com/NixOS/nixpkgs/commit/fdc53c5b2f1ee4446dd5709b06a071353d8f991a uses a different electron. The latter one is already cached in hydra and the former I still have to build myself. https://github.com/NixOS/nixpkgs/commit/fdc53c5b2f1ee4446dd5709b06a071353d8f991a indeed still has the same issue for me as well....
I'll continue investigating in the next few days when I have more time.
