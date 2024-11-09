From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc{10,11,12,13,14}: reorder .cfi_startproc with label
Date: Sat, 09 Nov 2024 10:29:49 +0000
Message-ID: <354734.c2466163493@nixpkgs.nixlore.dev>
In-Reply-To: <354734@nixpkgs.nixlore.dev>
References: <354734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354734#issuecomment-2466163493
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Doesn’t this mean that cross‐compilers will be broken? IIRC those are weird with old GCCs and `aarch64-darwin` anyway, but I think there’s at least one combination that works. Does the `.cfi_startproc` stuff apply to `aarch64-linux` at all?
