From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [24.11] python312Packages.python-multipart: fix CVE-2024-53981
Date: Sun, 08 Dec 2024 18:06:16 +0000
Message-ID: <362621.c2526295590@nixpkgs.nixlore.dev>
In-Reply-To: <362621@nixpkgs.nixlore.dev>
References: <362621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362621#issuecomment-2526295590
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Rename import to python_multipart

in https://github.com/Kludex/python-multipart/releases/tag/0.0.13 is a breaking change, so we need to use a patch instead.
