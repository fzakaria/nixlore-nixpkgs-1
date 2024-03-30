From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.63 -> 0.64, iwd: 2.16 -> 2.17
Date: Sat, 30 Mar 2024 22:52:01 +0000
Message-ID: <300282.r1970066501@nixpkgs.nixlore.dev>
In-Reply-To: <300282@nixpkgs.nixlore.dev>
References: <300282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300282#pullrequestreview-1970066501
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Hm, one build of ell failed and one passed on aarch64, I guess flaky test?

If you could, it'd be good to heed the warning and update `iwd` to use `--replace-fail` instead of `--replace`.

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
