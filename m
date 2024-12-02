From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildFHSEnv: fix cross compilation
Date: Mon, 02 Dec 2024 20:30:36 +0000
Message-ID: <361195.c2512749343@nixpkgs.nixlore.dev>
In-Reply-To: <361195@nixpkgs.nixlore.dev>
References: <361195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361195#issuecomment-2512749343
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it the case that _every_ use of `pkgsi686Linux` in the tree needs something similar?

```
rg pkgsi686Linux -tnix --sort=path
```

shows a good selection!
