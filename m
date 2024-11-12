From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nlohmann_json: patch tests to compile on clang-19
Date: Tue, 12 Nov 2024 07:45:26 +0000
Message-ID: <354913.c2469810757@nixpkgs.nixlore.dev>
In-Reply-To: <354913@nixpkgs.nixlore.dev>
References: <354913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354913#issuecomment-2469810757
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be a good idea to upstream the patch and use an URL to the patch instead?

I posted the diff in the bug report. https://github.com/nlohmann/json/issues/4490#issuecomment-2469778369. one test is ifdef-ed out and the others are missing `char8_t` due to not being build with c++20 (I assume) along with the types I removed for the test to compile. so I assume that the diff needs some work before it would be accepted for a PR. and using a url from an unmerged PR is now discouraged given that we've seen a few (perhaps just 1) examples of GitHub garbage collecting commits that are not part of a repository.
