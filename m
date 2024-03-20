From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: 7.0.2 -> 7.1.0
Date: Wed, 20 Mar 2024 14:17:08 +0000
Message-ID: <295615.r1949025027@nixpkgs.nixlore.dev>
In-Reply-To: <295615@nixpkgs.nixlore.dev>
References: <295615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295615#pullrequestreview-1949025027
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to build and run Bazel 7.1 on some real targets already up to date with 7.0.2.

I did have a different failure locally with the tests having to do with failed fetches from the bzlmod central registry. I ran it a few days ago, but I can rerun it to find the error message, or perhaps it is expected. I did not run the tests locally with the 7.0.2 upgrade, so I don't know that this PR is the culprit.

Reviewed-by: flurie <flurie@users.noreply.github.com>
