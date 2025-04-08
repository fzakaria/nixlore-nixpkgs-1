From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ants: 2.5.4 -> 2.6.0
Date: Tue, 08 Apr 2025 15:55:59 +0000
Message-ID: <396995.r2750535692@nixpkgs.nixlore.dev>
In-Reply-To: <396995@nixpkgs.nixlore.dev>
References: <396995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396995#pullrequestreview-2750535692
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

Builds and runs on x86_64-linux.  `nixpkgs-review` times out because `mrtrix` is timing out for unrelated reasons, but this is the only depending package and should not be affected by this patch release - I'll investigate that separately.

Also please merge #391624.

Reviewed-by: bcdarwin <bcdarwin@users.noreply.github.com>
