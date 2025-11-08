From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linger-users: Fix strict shell checks, fix for mutable users
Date: Sat, 08 Nov 2025 19:37:19 +0000
Message-ID: <363209.c3506826400@nixpkgs.nixlore.dev>
In-Reply-To: <363209@nixpkgs.nixlore.dev>
References: <363209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363209#issuecomment-3506826400
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all the PR tests check the result of the merge not the tip of the PR branch

indeed. However, checking out the PR branch and running the nixos tests will run against old nixpkgs. It makes review significantly easier to run against a current base system. So thank you, this does help!
