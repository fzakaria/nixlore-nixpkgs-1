From: "blinry" <blinry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: init at 1.1.2837
Date: Sat, 24 Feb 2024 16:19:06 +0000
Message-ID: <291129.c1962413685@nixpkgs.nixlore.dev>
In-Reply-To: <291129@nixpkgs.nixlore.dev>
References: <291129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291129#issuecomment-1962413685
X-GitHub-Login: blinry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your detailed review, @SuperSandro2000! :tada: I addressed all your points in a follow-up commit (which we could squash once we merge this PR).

All except one: Using the vendored libraries seems much less complicated right now compared to re-modelling the compilation process to allow using Nix' versions.
