From: "knl" <knl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_hpn: 9.7p1 -> 9.8p1
Date: Fri, 16 Aug 2024 13:08:36 +0000
Message-ID: <326807.c2293480520@nixpkgs.nixlore.dev>
In-Reply-To: <326807@nixpkgs.nixlore.dev>
References: <326807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326807#issuecomment-2293480520
X-GitHub-Login: knl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LeSuisse @tomberek could it be that this PR missed updating `openssh_gssapi` variant? I still see that it has 9.7p1, while others are 9.8p1:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/openssh/default.nix#L61
