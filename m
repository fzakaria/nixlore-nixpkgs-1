From: "tanshihaj" <tanshihaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: add procps as nativeCheckInputs, required for 'pgrep'
Date: Thu, 07 Dec 2023 19:03:26 +0000
Message-ID: <272736.c1845942121@nixpkgs.nixlore.dev>
In-Reply-To: <272736@nixpkgs.nixlore.dev>
References: <272736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272736#issuecomment-1845942121
X-GitHub-Login: tanshihaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPD: issue is not procps, but these lines:
https://github.com/redis/redis/blob/f2d59c4f91ef4ca1555abd04673d729f9d6f4af1/tests/support/util.tcl#L634-L641 plus build without sandbox plus nixpkgs installed over ubuntu image.
