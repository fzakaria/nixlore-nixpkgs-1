From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] top-level/all-packages: misc changes to support native FreeBSD
Date: Wed, 15 May 2024 08:14:18 +0000
Message-ID: <311789.c2111860800@nixpkgs.nixlore.dev>
In-Reply-To: <311789@nixpkgs.nixlore.dev>
References: <311789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311789#issuecomment-2111860800
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> libuuid is provided by e2fsprogs on freebsd

Can you explain this some more?  Can we not use the same libuuid implementation as on Linux?  (util-linux certainly builds a subset of itself for Darwin.)
