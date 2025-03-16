From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openmpi: fix wrapperData on darwin platform
Date: Sun, 16 Mar 2025 07:41:24 +0000
Message-ID: <389036.c2727245267@nixpkgs.nixlore.dev>
In-Reply-To: <389036@nixpkgs.nixlore.dev>
References: <389036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389036#issuecomment-2727245267
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just wondering how many packages on darwin benefit from this pr, e.g (on aarch64-darwin) scalapack was built with failure

I see now. You should be able to write a script with `hydra-check` that compute such a diff.
