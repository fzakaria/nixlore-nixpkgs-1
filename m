From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_deno_1.46.3_=E2=86=92_2.0.0?=
Date: Mon, 14 Oct 2024 18:46:33 +0000
Message-ID: <348599.c2411993307@nixpkgs.nixlore.dev>
In-Reply-To: <348599@nixpkgs.nixlore.dev>
References: <348599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348599#issuecomment-2411993307
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello. Deno 2 has been merged, it just hasn't reached unstable yet.

#347484

I dont plan on backporting 2 for a few reasons.

1. Stable is always fairly behind on Deno so for latest I would advise pulling in deno from unstable.
2. Deno 2 introduces breaking changes which is against our policy for backports (might also require a rust backport)
3. 24.11 will be released in the near future

Thanks :)
