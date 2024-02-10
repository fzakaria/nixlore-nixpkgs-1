From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 10 Feb 2024 00:27:10 +0000
Message-ID: <287611.c1936769168@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#issuecomment-1936769168
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't looked at this yet, but one thing:

> Use package name to decide implementation, allows for overriding the package.

what do you think about adding a field for this in meta on the two packages instead (meta.kerberosFlavor or something)? Feels kind of wrong to use the package name for this, I'd expect to be able to change it freely with e.g. overrides and be essentially for display only.
