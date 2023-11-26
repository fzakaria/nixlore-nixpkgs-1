From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakechroot: apply patch to fix crash in __readlinkat_chk
Date: Sun, 26 Nov 2023 19:11:08 +0000
Message-ID: <269911.r1749402196@nixpkgs.nixlore.dev>
In-Reply-To: <269911@nixpkgs.nixlore.dev>
References: <269911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269911#pullrequestreview-1749402196
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@yorickvP for some reason now ofborg-eval fails, although nixpkgs-review worked :shrug: 

but I can confirm that it fixes crash, reproducible via https://discourse.nixos.org/t/cant-get-coredump-from-nixbld-user/31090

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
