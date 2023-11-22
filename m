From: "freshprince" <freshprince@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel update to 6.6.0 breaks CIFS/SMB mounting for DNS-based share addresses
Date: Wed, 22 Nov 2023 14:57:59 +0000
Message-ID: <265521.c1822929593@nixpkgs.nixlore.dev>
In-Reply-To: <265521@nixpkgs.nixlore.dev>
References: <265521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265521#issuecomment-1822929593
X-GitHub-Login: freshprince
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a [patch floating around](https://lore.kernel.org/all/20231109150148.6273-1-pc@manguebit.com/) but it doesn't seem to be in the [changelog for 6.6.1](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.6.1) or [6.6.2](https://cdn.kernel.org/pub/linux/kernel/v6.x/ChangeLog-6.6.2).
