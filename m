From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] nodejs*: fix test failure on darwin on latest MacOS 15.4
Date: Mon, 21 Apr 2025 07:56:05 +0000
Message-ID: <400401.c2817878308@nixpkgs.nixlore.dev>
In-Reply-To: <400401@nixpkgs.nixlore.dev>
References: <400401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400401#issuecomment-2817878308
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if it's GHA-related or if it's a different thing going on, but the failure reported in https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14566873668 have nothing to do with this PR and are not seen on Hydra (it also doesn't reproduce on my machine, but I can only speak for aarch64-darwin). I wonder why it's not picking up nodejs_23 as well
