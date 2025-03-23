From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Sun, 23 Mar 2025 16:30:29 +0000
Message-ID: <386513.c2746300198@nixpkgs.nixlore.dev>
In-Reply-To: <386513@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#issuecomment-2746300198
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The OfBorg CI test building xyzservices on aarch64-linux fails because an inline test of `perl5` doesn't pass. This is unrelated to this PR, but might hint that it's a bit unrealistic to expect `python3Packages.xyzservices` to build smoothly on the staging branch.

The tests should be lighter:
@ofborg build python3Packages.pytestCheckHook.tests
