From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapRustcWith: allow --sysroot to be overridden
Date: Sun, 17 Dec 2023 14:18:59 +0000
Message-ID: <274853.c1859185927@nixpkgs.nixlore.dev>
In-Reply-To: <274853@nixpkgs.nixlore.dev>
References: <274853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274853#issuecomment-1859185927
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this change we should be able to revert the hacky fix of rust-hypervisor-firmware in https://github.com/NixOS/nixpkgs/pull/257345 cc @astro
