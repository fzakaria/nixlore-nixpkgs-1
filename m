From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpostal: fix build with GCC14
Date: Sun, 02 Feb 2025 20:24:53 +0000
Message-ID: <375451.r2588630343@nixpkgs.nixlore.dev>
In-Reply-To: <375451@nixpkgs.nixlore.dev>
References: <375451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375451#pullrequestreview-2588630343
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can't test osmscout-server, as other dependencies (valhalla, possibly others too) are also broken. libpostal that builds is definitely better than libpostal that doesn't, so this looks good to me.

Reviewed-by: Thra11 <Thra11@users.noreply.github.com>
