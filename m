From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] primesieve: 11.2 -> 12.0
Date: Thu, 22 Feb 2024 09:21:02 +0000
Message-ID: <290040.c1959023054@nixpkgs.nixlore.dev>
In-Reply-To: <290040@nixpkgs.nixlore.dev>
References: <290040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290040#issuecomment-1959023054
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, GAP errored out twice on Hydra aarch64 :/ Maybe the garbage collection problems I saw on aarch64 back in 2022 have returned. The failure on this PR is an intermittent due to the test being random, I've filed an issue upstream.
