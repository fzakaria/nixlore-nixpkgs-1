From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] foxotron: fix build due to deprecated C stdint import in vendored dependency
Date: Fri, 19 Jan 2024 17:05:11 +0000
Message-ID: <281918.c1900776388@nixpkgs.nixlore.dev>
In-Reply-To: <281918@nixpkgs.nixlore.dev>
References: <281918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281918#issuecomment-1900776388
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A nit but GitHub resolves `#<number>` into links to issues/PRs, and leaves a mention of the referee on the linked issues/PRs. Not sure if that's worth a re-commit.
![image](https://github.com/NixOS/nixpkgs/assets/23431373/f7c546a7-2c10-49e9-8f4c-f4aa581cd97f)

Otherwise looks fine on paper, waiting for OfBorg CI to check if the build's fixed everywhere now.
