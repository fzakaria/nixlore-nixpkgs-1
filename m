From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-mail: 0.3.6 -> 0.4.0
Date: Wed, 25 Oct 2023 16:09:33 +0000
Message-ID: <263312.r1697764220@nixpkgs.nixlore.dev>
In-Reply-To: <263312@nixpkgs.nixlore.dev>
References: <263312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263312#pullrequestreview-1697764220
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> @pacien this release contains some breaking changes, let me know if you have
> some time to test that the nixos-module still works properly.

No change needed for the module.
(The split config files are just imported from the main one we're writing).

NixOS VM module test passing fine;
Diff looks good to me :+1:

Reviewed-by: pacien <pacien@users.noreply.github.com>
