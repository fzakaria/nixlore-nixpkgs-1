From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/node-red: fix `cfg.package` default value documentation
Date: Sat, 16 Dec 2023 21:30:51 +0000
Message-ID: <274808.r1785310623@nixpkgs.nixlore.dev>
In-Reply-To: <274808@nixpkgs.nixlore.dev>
References: <274808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274808#pullrequestreview-1785310623
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

lmao a fix for a fix for a for fix for a treewide change that had a typo.

I somehow did not think of checking how the option is rendered.
I was just focused on unbreaking eval and did not consider checking the `mkPackageOption` docs/implementation.

Thanks a lot!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
