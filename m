From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cjdns: prefer 'install' over 'chmod'
Date: Mon, 01 Apr 2024 12:37:55 +0000
Message-ID: <300519.rc1546279843@nixpkgs.nixlore.dev>
In-Reply-To: <300519.patch.6cde88523e3d@nixpkgs.nixlore.dev>
References: <300519@nixpkgs.nixlore.dev> <300519.patch.6cde88523e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300519#discussion_r1546279843
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/cjdns.nix b/nixos/modules/services/networking/cjdns.nix
> @@ -247,11 +247,8 @@ in
>              ${pkg}/bin/makekeys | { read private ipv6 public; }
>  
>              umask 0077

umask is no longer necessary?
