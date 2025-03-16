From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildBazelPackage: unify bazel binary across deps and build derivations
Date: Sun, 16 Mar 2025 20:07:10 +0000
Message-ID: <390472.c2727624980@nixpkgs.nixlore.dev>
In-Reply-To: <390472@nixpkgs.nixlore.dev>
References: <390472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390472#issuecomment-2727624980
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as draft since I do not have access to hardware to update all the necessary fetchAttrs hashes. I have access to an aarch64-linux machine but not other platforms. Any help updating these fetchAttrs hashes would be much appreciated!

(All that's needed is to pick a `lib.fakeHash` in 7cd1cbd, run nix-build, and replace the `lib.fakeHash` with the output from nix-build.)
