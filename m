From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kavita: 0.7.1.4 -> 0.7.11.2
Date: Mon, 06 Nov 2023 15:08:35 +0000
Message-ID: <263649.c1795045387@nixpkgs.nixlore.dev>
In-Reply-To: <263649@nixpkgs.nixlore.dev>
References: <263649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263649#issuecomment-1795045387
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for the PR!

> As-is, I think this change is technically breaking, as I changed the option names. Should I change it so older configurations continue working / show a deprecation warning?

Yup! Use [`mkRenamedOptionModule`](https://github.com/NixOS/nixpkgs/blob/a19e84717c3ea0a0d8c646e5ee351aea3bedd609/lib/modules.nix#L1110) for that.
