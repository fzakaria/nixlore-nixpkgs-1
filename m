From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/resolvconf: add `::1` as local dns resolver
Date: Sun, 07 Apr 2024 01:31:05 +0000
Message-ID: <296159.c2041266878@nixpkgs.nixlore.dev>
In-Reply-To: <296159@nixpkgs.nixlore.dev>
References: <296159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296159#issuecomment-2041266878
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke bind DNS resolving for me, please see #302228.
