From: "NeuerUser" <NeuerUser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/incus: add AppArmor rules
Date: Tue, 03 Mar 2026 06:52:18 +0000
Message-ID: <386060.c3989052801@nixpkgs.nixlore.dev>
In-Reply-To: <386060@nixpkgs.nixlore.dev>
References: <386060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386060#issuecomment-3989052801
X-GitHub-Login: NeuerUser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MakiseKurisu 
Could you have a look at https://github.com/nixos/nixpkgs/issues/494310 ?
It seems gzip is being blocked by apparmor, making import of images or backups impossible. 

Thanks!
