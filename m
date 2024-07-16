From: "DarkOnion0" <DarkOnion0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] appflowy: add support for darwin, modernize package and format using nixfmt
Date: Tue, 16 Jul 2024 14:57:34 +0000
Message-ID: <327491.r2180518880@nixpkgs.nixlore.dev>
In-Reply-To: <327491@nixpkgs.nixlore.dev>
References: <327491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327491#pullrequestreview-2180518880
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for porting appflowy to darwin. I always wanted to do so, but I don't own a mac, so I was always a bit reluctant 😬.

Regarding the linux parts, it works and builds as excepted.

However, even though I like what you have done, would you mind also adding you as a maintainer? Not to do the casual update stuff, but rather if something suddenly goes wrong regarding the darwin platforms and that it needs some extended debugging.

Overall, it looks good to me :+1:, just keep in mind that I've updated appflowy to the latest version few minutes ago (#327668)!

---

Result of `nixpkgs-review pr 327491` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- appflowy

Reviewed-by: DarkOnion0 <DarkOnion0@users.noreply.github.com>
