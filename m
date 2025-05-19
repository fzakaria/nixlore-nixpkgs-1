From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/image/repart: Use own assertions / warnings.
Date: Mon, 19 May 2025 08:37:47 +0000
Message-ID: <406940.c2890134571@nixpkgs.nixlore.dev>
In-Reply-To: <406940@nixpkgs.nixlore.dev>
References: <406940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406940#issuecomment-2890134571
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A similar solution was previously discussed. I believe this is worth looking into again, particularly now, as we can "avoid" adding a `lib` function, which is very coupled with the module.

- Rebased https://github.com/NixOS/nixpkgs/pull/207187

cc @infinisil @hsjobeki

-----

It feels unfortunate that we're doing this right before we have the means,
- https://github.com/NixOS/nixpkgs/pull/391544

... to implement properly:
- https://github.com/NixOS/nixpkgs/pull/97023

... but we have to see users' reality for what it is, and `assertions.nix` will stick around for another while anyway.
