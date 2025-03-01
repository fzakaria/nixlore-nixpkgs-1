From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust: fix splicing for rust hooks
Date: Sat, 01 Mar 2025 08:58:03 +0000
Message-ID: <369424.c2692079663@nixpkgs.nixlore.dev>
In-Reply-To: <369424@nixpkgs.nixlore.dev>
References: <369424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369424#issuecomment-2692079663
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The removal of `setEnv` unset a bunch of useful variables typically used by crates like `cc-rs`. For example `CC_<target>`/`CXX_<target>`/`HOST_CC`/`HOST_CXX`.
