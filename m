From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] treewide: support structuredAttrs in setup hooks (part 3)
Date: Sun, 08 Sep 2024 20:33:39 +0000
Message-ID: <340592.c2336816245@nixpkgs.nixlore.dev>
In-Reply-To: <340592@nixpkgs.nixlore.dev>
References: <340592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340592#issuecomment-2336816245
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xcbuild changes look fine. They match (more or less) what I’ve done in my Darwin refactor branch.

Another good test case on Darwin is MoltenVK. Its scheme has spaces, which doesn’t work without structured attrs.

 Ignore the new SDK stuff, but this is what it should look like when it can use xcbuildHook: https://github.com/reckenrode/nixpkgs/blob/darwin-sdk-refactor/pkgs/os-specific/darwin/moltenvk/default.nix#L131-L142
