From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] by-name-overlay: don't include empty directories
Date: Tue, 24 Sep 2024 16:21:19 +0000
Message-ID: <340778.c2371756589@nixpkgs.nixlore.dev>
In-Reply-To: <340778@nixpkgs.nixlore.dev>
References: <340778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340778#issuecomment-2371756589
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Essentially, although it would likely make sense to create a more generic fix if possible (without performance regressions)

Agreed. This is one of the places where Nix builtins could be highly leveraged, since they're able to make these tests much cheaper in aggregate than is possible in pure Nix. It would take a high degree of coordination across deployed Nix runtimes (Lix, Nix, maybe Tvix) to do that.
