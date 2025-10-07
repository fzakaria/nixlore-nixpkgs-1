From: "kzrnm" <kzrnm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] online-judge-verify-helper: init at 5.6.0
Date: Tue, 07 Oct 2025 13:00:15 +0000
Message-ID: <420544.c3376790557@nixpkgs.nixlore.dev>
In-Reply-To: <420544@nixpkgs.nixlore.dev>
References: <420544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420544#issuecomment-3376790557
X-GitHub-Login: kzrnm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This program is also used as a library by [competitive-verifier](https://github.com/competitive-verifier/competitive-verifier), which wraps oj-verify and works faster. I would try packaging it later.

I'm the author of competitive-verifier.

**competitive-verifier** is an independent library inspired by oj-verify, **not a wrapper** around it.
If the current setup assumes that competitive-verifier depends on oj-verify, I recommend correcting that assumption.
