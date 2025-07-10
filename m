From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Thu, 10 Jul 2025 11:42:48 +0000
Message-ID: <423933.c3057099357@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#issuecomment-3057099357
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like a sensible enough direction. Even better would be if we could if we could have one output per module, or even one derivation per module. But that might not be easy to achieve.

I plan to split the outputs of the kernel images as part of my ongoing refactoring, but that shouldn’t conflict with this (semantically – diff‐wise, it probably will).
