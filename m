From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: fix typo
Date: Mon, 11 Dec 2023 13:56:27 +0000
Message-ID: <273545.c1850129403@nixpkgs.nixlore.dev>
In-Reply-To: <273545@nixpkgs.nixlore.dev>
References: <273545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273545#issuecomment-1850129403
X-GitHub-Login: SharzyL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that nixos manual generator cannot handle a type like `types.attrsOf (types.either types.path (types.submodule { ... } ))`, hence the description is never evaluated and `lib.mkDoc` never produced an error
