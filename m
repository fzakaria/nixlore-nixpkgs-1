From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud*: build from source
Date: Thu, 22 May 2025 08:46:39 +0000
Message-ID: <354035.c2900407145@nixpkgs.nixlore.dev>
In-Reply-To: <354035@nixpkgs.nixlore.dev>
References: <354035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354035#issuecomment-2900407145
X-GitHub-Login: provokateurin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me `npm ci` is stuck as well and it's not the kernel bug since I run `6.14.6`.
I also tried to check with strace what is going on, but it just stops at a `read` syscall and then nothing happens anymore.
