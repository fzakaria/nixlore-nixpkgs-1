From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] boost: 1.81 -> 1.86
Date: Fri, 22 Nov 2024 16:40:36 +0000
Message-ID: <356102.r2455017661@nixpkgs.nixlore.dev>
In-Reply-To: <356102@nixpkgs.nixlore.dev>
References: <356102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356102#pullrequestreview-2455017661
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems like a good idea; 1.81 has issues with GCC 14. We should probably backport fixes, but it seems indicative.

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
