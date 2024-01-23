From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pmix: split outputs to out and dev
Date: Tue, 23 Jan 2024 19:33:42 +0000
Message-ID: <282034.rc1463897854@nixpkgs.nixlore.dev>
In-Reply-To: <282034.rc1463329833@nixpkgs.nixlore.dev>
References: <282034@nixpkgs.nixlore.dev> <282034.rc1463329833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282034#discussion_r1463897854
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pmix/default.nix b/pkgs/development/libraries/pmix/default.nix

I am open to replacing it, preferably with a simple patch (or substituteInPlace). The current solution will also not just break silently.
