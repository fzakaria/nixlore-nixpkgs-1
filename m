From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: upgrade to repository2-3
Date: Sun, 16 Feb 2025 03:18:14 +0000
Message-ID: <360151.r2619530953@nixpkgs.nixlore.dev>
In-Reply-To: <360151@nixpkgs.nixlore.dev>
References: <360151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360151#pullrequestreview-2619530953
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think we have to do a little more work to make the architectures more specific than 'all', but it's working on x86_64-linux and aarch64-darwin. Google's repos are just broken and probably we'll have to download the files as we're updating them and guess the architecture in order to fix that.

Reviewed-by: numinit <numinit@users.noreply.github.com>
