From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.escapeRegex: fix with `boost::regex` implementation
Date: Fri, 01 Dec 2023 01:18:45 +0000
Message-ID: <271245.c1835248344@nixpkgs.nixlore.dev>
In-Reply-To: <271245@nixpkgs.nixlore.dev>
References: <271245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271245#issuecomment-1835248344
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Revert in https://github.com/NixOS/nix/pull/9508 was merged, it also includes your report as a test case, so this shouldn't be a problem going forward :)
