From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.9.15 -> 1.9.16
Date: Fri, 05 Apr 2024 15:01:05 +0000
Message-ID: <301853.r1983451846@nixpkgs.nixlore.dev>
In-Reply-To: <301853@nixpkgs.nixlore.dev>
References: <301853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301853#pullrequestreview-1983451846
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. We should switch to using zstd as upstream has, but we [need](https://github.com/fwupd/fwupd/commit/16ad8a9d57f0ec14befb527c412731e835724248#diff-30d8f6be6320feeacf686be94f48c70869b52630e01ea625f0f15adc0d57c3e4R225) to update `libxmlb` first.

Since that needs to go via staging, I think it's probably preferable to do this bump like so, and get rid of xz later (or even as part of the libxmlb bump, if someone has the time).

Reviewed-by: amaxine <amaxine@users.noreply.github.com>
