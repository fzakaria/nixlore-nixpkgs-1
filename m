From: "scraptux" <scraptux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpc: 1.71.0 -> 1.72.0
Date: Sun, 11 May 2025 13:02:52 +0000
Message-ID: <406160.c2869842441@nixpkgs.nixlore.dev>
In-Reply-To: <406160@nixpkgs.nixlore.dev>
References: <406160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406160#issuecomment-2869842441
X-GitHub-Login: scraptux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The packages are already available for Python 3.13.
The standard alias for python3Packages refers to python312Packages, so I think it would be out of line to use python313Packages.

See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md
