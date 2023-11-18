From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: Add withCompressInstall flag
Date: Sat, 18 Nov 2023 07:17:14 +0000
Message-ID: <267946.c1817421846@nixpkgs.nixlore.dev>
In-Reply-To: <267946@nixpkgs.nixlore.dev>
References: <267946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267946#issuecomment-1817421846
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Emacs is known for being heavy and slow.

I would contest that, but maybe that's not the point of the PR :)

Anyways, this is not about how fast Emacs an execute a given built-in function—those will either be byte- or natively-compiled. This is really about jump-to-definition and other operations, that want to operate on the source code of these functions.
