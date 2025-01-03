From: "eliasp" <eliasp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/automx2: multi-domain support, service improvements, configurability
Date: Fri, 03 Jan 2025 22:08:53 +0000
Message-ID: <370074.rc1902203131@nixpkgs.nixlore.dev>
In-Reply-To: <370074.rc1901414575@nixpkgs.nixlore.dev>
References: <370074@nixpkgs.nixlore.dev> <370074.rc1901414575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370074#discussion_r1902203131
X-GitHub-Login: eliasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/automx2/default.nix b/pkgs/development/python-modules/automx2/default.nix

Good news! After a [conversation about this feature](https://github.com/rseichter/automx2/issues/29#issuecomment-2567261730) upstream [added support](https://github.com/rseichter/automx2/tree/sdn-003) for `sd_notify()`, so I'll give the upstream support a try and drop downstream support after that.
