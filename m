From: "tywtyw2002" <tywtyw2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ocserv: "error in crypt()" in ocpasswd
Date: Mon, 09 Sep 2024 22:37:04 +0000
Message-ID: <333428.c2339272546@nixpkgs.nixlore.dev>
In-Reply-To: <333428@nixpkgs.nixlore.dev>
References: <333428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333428#issuecomment-2339272546
X-GitHub-Login: tywtyw2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had same issue with nix@cfd6b5fc90b15709b780a5a1619695a88505a176.

`ocpasswd` and `ocserv` unable to use the file password as auth method. The `ocserv` will failed when auth with password due to this error.

The actually error code for crypt() is 22 EINVAL.
