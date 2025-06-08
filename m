From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: update to git HEAD and fix build
Date: Sun, 08 Jun 2025 17:10:59 +0000
Message-ID: <414270.c2954181899@nixpkgs.nixlore.dev>
In-Reply-To: <414270@nixpkgs.nixlore.dev>
References: <414270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414270#issuecomment-2954181899
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appreciate the review, thank you!

I've incorporated those changes with the only change being that `libGL` is still needed since tic-80's building `sdlgpu`, and that depends on it.
