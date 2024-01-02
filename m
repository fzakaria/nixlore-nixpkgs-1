From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix missing ipv6 support
Date: Tue, 02 Jan 2024 07:00:12 +0000
Message-ID: <278184.c1873673617@nixpkgs.nixlore.dev>
In-Reply-To: <278184@nixpkgs.nixlore.dev>
References: <278184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278184#issuecomment-1873673617
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we gate it to just darwin and target master still or would it be still to big in terms of rebuilds?

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-causing-mass-rebuilds says over 500 is considered a mass rebuild event, so seems like it needs to target staging regardless.
