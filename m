From: "dibenzepin" <dibenzepin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinycc
Date: Wed, 01 Jan 2025 07:12:54 +0000
Message-ID: <369527.c2566883861@nixpkgs.nixlore.dev>
In-Reply-To: <369527@nixpkgs.nixlore.dev>
References: <369527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369527#issuecomment-2566883861
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm, some functions probs just need some int declarations: https://gcc.gnu.org/gcc-14/porting_to.html#c
