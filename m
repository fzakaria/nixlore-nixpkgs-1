From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] zabbix50: 5.0.37 -> 5.0.41, zabbix60: 6.0.21 -> 6.0.26
Date: Thu, 29 Feb 2024 06:18:11 +0000
Message-ID: <291412.c1970482033@nixpkgs.nixlore.dev>
In-Reply-To: <291412@nixpkgs.nixlore.dev>
References: <291412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291412#issuecomment-1970482033
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This [broke evaluation](https://hydra.nixos.org/build/251417979) and blocks channels.  The `zabbix40` wasn't adjusted for parameter rename.
