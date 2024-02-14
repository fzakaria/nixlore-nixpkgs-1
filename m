From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 7.0.0 -> 7.0.2
Date: Wed, 14 Feb 2024 02:50:05 +0000
Message-ID: <285544.r1879279875@nixpkgs.nixlore.dev>
In-Reply-To: <285544@nixpkgs.nixlore.dev>
References: <285544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285544#pullrequestreview-1879279875
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I ran `nixpkgs-review` and tested the Bazel binary on a few targets in large Bazel 7 project on x86_64-linux. I did not test the hermetic `/tmp` fix specifically, but I have had some users verify that 7.0.2 fixes the issue for them, so I am satisfied.

I can also run `nixpkgs-review` on aarch64-darwin, but I'm not sure how functional this is on darwin in general? The meta info indicates it is.

Reviewed-by: flurie <flurie@users.noreply.github.com>
