From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kerberos_server: use krb format generator, plus misc cleanup
Date: Sat, 17 Feb 2024 13:36:03 +0000
Message-ID: <287611.c1950181109@nixpkgs.nixlore.dev>
In-Reply-To: <287611@nixpkgs.nixlore.dev>
References: <287611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287611#issuecomment-1950181109
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NikolayTach if you want to have krb5 libraries both statically and as shared libraries, you need to build it twice, i.e. once normally and once from pkgsStatic.

But this doesn't belong here either way, this PR is about the Kerberos server service. If there's some issue, ask in the community channels or open a new issue (https://github.com/NixOS/nixpkgs/issues)
