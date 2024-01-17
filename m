From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: how to specify custom import procedure
Date: Wed, 17 Jan 2024 13:46:31 +0000
Message-ID: <278418.c1895846715@nixpkgs.nixlore.dev>
In-Reply-To: <278418@nixpkgs.nixlore.dev>
References: <278418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278418#issuecomment-1895846715
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it should be possible to do this, why not just rename your pools to be unique (e.g. with unique host name or some random ID suffix)? That’s what I do, anyway, as it greatly reduces confusion and mistakes.
