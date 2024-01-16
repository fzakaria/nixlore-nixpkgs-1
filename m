From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Check if all nix files are parseable
Date: Tue, 16 Jan 2024 17:38:56 +0000
Message-ID: <279892.c1894209498@nixpkgs.nixlore.dev>
In-Reply-To: <279892@nixpkgs.nixlore.dev>
References: <279892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279892#issuecomment-1894209498
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dasJ. This "Check whether nix files are parseable" job is failing in two of my pull requests (https://github.com/NixOS/nixpkgs/pull/281340 and https://github.com/NixOS/nixpkgs/pull/281306). There seems to be a problem with quoting file paths. Do you know what could be wrong?
