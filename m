From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix useMoldLinker when cross compiling
Date: Thu, 24 Apr 2025 16:21:52 +0000
Message-ID: <400749.r2791811194@nixpkgs.nixlore.dev>
In-Reply-To: <400749@nixpkgs.nixlore.dev>
References: <400749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400749#pullrequestreview-2791811194
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

this does require the linked PR to properly fix cross compilation, but it should be safe to merge these in any order.

given the previous failure mode would appear to be that `mold` was just silently not being used for cross compilation, it would be nice to have some regression test for that if it's not too difficult to write.

Reviewed-by: uninsane <uninsane@users.noreply.github.com>
