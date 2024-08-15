From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanata: test enabling kanata using nixos-rebuild switch
Date: Thu, 15 Aug 2024 12:18:45 +0000
Message-ID: <333955.rc1718325431@nixpkgs.nixlore.dev>
In-Reply-To: <333955.patch.1d1ce5b7da7b@nixpkgs.nixlore.dev>
References: <333955@nixpkgs.nixlore.dev> <333955.patch.1d1ce5b7da7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333955#discussion_r1718325431
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/kanata.nix b/nixos/tests/kanata.nix

Is there a way to "include" this test into the `sysinit-reactivation` test?  Is that desirable?  Or should this test be move into the `sysinit-reactivation` test?
