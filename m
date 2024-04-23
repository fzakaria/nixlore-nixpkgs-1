From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] testers: add more parameters, add testVersion to my maintained packages
Date: Tue, 23 Apr 2024 16:20:35 +0000
Message-ID: <306307.rc1576539197@nixpkgs.nixlore.dev>
In-Reply-To: <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
References: <306307@nixpkgs.nixlore.dev> <306307.patch.701947beb69f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306307#discussion_r1576539197
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/default.nix b/pkgs/build-support/testers/default.nix

The tests for this tester are lacking; not your fault, but it makes it hard to tell whether this will might break other usages.
Could you write tests for at least the new behavior?
