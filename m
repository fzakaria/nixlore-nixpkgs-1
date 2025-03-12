From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.4 -> 2025.6.1
Date: Wed, 12 Mar 2025 17:40:26 +0000
Message-ID: <380203.r2679359476@nixpkgs.nixlore.dev>
In-Reply-To: <380203@nixpkgs.nixlore.dev>
References: <380203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380203#pullrequestreview-2679359476
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've built this package in every way the parameter attribute set allows me, and always got suitable output when applying `slangc` to the code snippet from the [Getting Started](https://shader-slang.org/slang/user-guide/get-started.html) page.
I've also spent hours going over the `package.nix` and there is nothing that negatively captures my attention.

LGTM.

Reviewed-by: bengsparks <bengsparks@users.noreply.github.com>
