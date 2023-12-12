From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] agdaPackages.standard-library: 1.7.3 -> 2.0
Date: Tue, 12 Dec 2023 14:57:57 +0000
Message-ID: <273765.r1777689751@nixpkgs.nixlore.dev>
In-Reply-To: <273765@nixpkgs.nixlore.dev>
References: <273765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273765#pullrequestreview-1777689751
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should add the `--include-deprecated` flag on the call to `GenerateEverything.hs`. This means that if you use a deprecated module the warnings actually show up instead of giving an error about things not being built
