From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] build-support/go: support `finalAttrs` through `lib.extendMkDerivation`
Date: Sun, 16 Mar 2025 15:20:01 +0000
Message-ID: <390220.r2688722843@nixpkgs.nixlore.dev>
In-Reply-To: <390220@nixpkgs.nixlore.dev>
References: <390220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390220#pullrequestreview-2688722843
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see zero rebuilds, I think it's good. I did read through the ~derivation~ build helper and I strongly suspect it could be rewritten (maybe with rebuilds) in a different style now.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
