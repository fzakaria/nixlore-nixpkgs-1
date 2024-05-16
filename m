From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] everdo: init at 1.9.0
Date: Thu, 16 May 2024 11:50:14 +0000
Message-ID: <311934.c2115019912@nixpkgs.nixlore.dev>
In-Reply-To: <311934@nixpkgs.nixlore.dev>
References: <311934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311934#issuecomment-2115019912
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks great! Just one minor addition, I would change the `--replace` to `--replace-fail` in the `substituteInPlace` just because the former is deprecated and gives the warning:

`WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}.`
