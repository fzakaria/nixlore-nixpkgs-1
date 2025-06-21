From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.root: add Python package for root
Date: Sat, 21 Jun 2025 19:21:36 +0000
Message-ID: <418688.c2993732877@nixpkgs.nixlore.dev>
In-Reply-To: <418688@nixpkgs.nixlore.dev>
References: <418688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418688#issuecomment-2993732877
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments after going through the code:

- How about converting the dependent Python packages to use `python3Packages.root`?
- Adding package tests for C++ source/so loading would also be great.
