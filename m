From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildFHSEnv: implement overriding
Date: Tue, 10 Dec 2024 01:27:20 +0000
Message-ID: <358977.rc1877029990@nixpkgs.nixlore.dev>
In-Reply-To: <358977.rc1876438448@nixpkgs.nixlore.dev>
References: <358977@nixpkgs.nixlore.dev> <358977.rc1876438448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358977#discussion_r1877029990
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/bwScript.nix b/pkgs/build-support/build-fhsenv-bubblewrap/bwScript.nix

in hindsight the reasoning in the commit message isn't good as there is also a way of wrapping it without causing `nixfmt` to indent the whole file. With the separation we gain some clarity in my opinion as `buildFHSenv` basically consists of two mostly independent steps (build rootfs and wrap it).

Though i have to admit that the clarity gain is marginal.
