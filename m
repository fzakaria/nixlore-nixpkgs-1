From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: 4.20.0 -> 4.20.1
Date: Sat, 11 May 2024 00:42:15 +0000
Message-ID: <310207.c2105412111@nixpkgs.nixlore.dev>
In-Reply-To: <310207@nixpkgs.nixlore.dev>
References: <310207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310207#issuecomment-2105412111
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`samba.passthru.tests.pkg-config` is failing, but that also happens on master

@ofborg build samba samba.passthru.tests.version
