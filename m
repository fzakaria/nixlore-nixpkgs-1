From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cataclysm-dda: fix gcc 13 build with 3 debian patches.
Date: Sun, 21 Jan 2024 00:30:33 +0000
Message-ID: <282444.c1902462181@nixpkgs.nixlore.dev>
In-Reply-To: <282444@nixpkgs.nixlore.dev>
References: <282444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282444#issuecomment-1902462181
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would you mind telling me if fetchpatch is the best way to apply these or if I should use something else?

Using `fetchpatch` is preferred, and your code looks good.
