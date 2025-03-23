From: "michaelvl" <michaelvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ko: 0.15.4 -> 0.17.1
Date: Sun, 23 Mar 2025 07:17:20 +0000
Message-ID: <390325.c2746064487@nixpkgs.nixlore.dev>
In-Reply-To: <390325@nixpkgs.nixlore.dev>
References: <390325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390325#issuecomment-2746064487
X-GitHub-Login: michaelvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have investigated the go 1.24 issue in `ko` further. It is rather easy to reproduce the failing test-cases with `ko` from https://github.com/ko-build/ko, hence I think the only way to make the `0.17.1` update available is to continue to use go 1.23 and wait with go 1.24 until the issue is fixed in https://github.com/ko-build/ko
