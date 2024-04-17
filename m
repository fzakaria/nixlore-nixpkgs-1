From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow for resolving IPv6 addresses only
Date: Wed, 17 Apr 2024 08:05:37 +0000
Message-ID: <304642.r2005328428@nixpkgs.nixlore.dev>
In-Reply-To: <304642@nixpkgs.nixlore.dev>
References: <304642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304642#pullrequestreview-2005328428
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about we are converting this to an extraResolverArguments list option and migrate the existing into that?
