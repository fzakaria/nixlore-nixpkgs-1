From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd-ui: 0.4 -> 0.5
Date: Fri, 01 Dec 2023 22:10:50 +0000
Message-ID: <271447.c1836847375@nixpkgs.nixlore.dev>
In-Reply-To: <271447@nixpkgs.nixlore.dev>
References: <271447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271447#issuecomment-1836847375
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jnsgruk for next bump you should add `passthru.tests.default = nixosTests.lxd.ui` or something so that the tests run automatically.
