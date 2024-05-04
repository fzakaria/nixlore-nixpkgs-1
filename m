From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: allow building on all platforms
Date: Sat, 04 May 2024 16:02:07 +0000
Message-ID: <308994.c2094277494@nixpkgs.nixlore.dev>
In-Reply-To: <308994@nixpkgs.nixlore.dev>
References: <308994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308994#issuecomment-2094277494
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is that true though ? I would prefer to have it fail the build, or mark it as failed automatically.

If your package depends on autopatchelf, you probably do not want it to silently turn into a noop. And you probably do not want to use it for these platforms anyway.

Le 4 mai 2024 16:16:28 GMT+02:00, Nick Cao ***@***.***> a écrit :
>While the hook should be available on all `hostPlatform`, it should be nop for non-elf `targetPlatform`.
>
>-- 
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/308994#issuecomment-2094217778
>You are receiving this because your review was requested.
>
>Message ID: ***@***.***>
