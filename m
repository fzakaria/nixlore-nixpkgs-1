From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: 2.40.4 -> 2.41
Date: Tue, 29 Apr 2025 13:45:57 +0000
Message-ID: <391562.c2838989174@nixpkgs.nixlore.dev>
In-Reply-To: <391562@nixpkgs.nixlore.dev>
References: <391562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391562#issuecomment-2838989174
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looking. Probably we can just disable that new program on non-Linux.

They forgot to add the patch to the release. (https://github.com/util-linux/util-linux/pull/3013#issuecomment-2804646030)
Can we backport this?
@alyssais @vcunat
