From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openusd
Date: Sat, 08 Feb 2025 16:54:29 +0000
Message-ID: <380230.c2645842198@nixpkgs.nixlore.dev>
In-Reply-To: <380230@nixpkgs.nixlore.dev>
References: <380230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380230#issuecomment-2645842198
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we should set `passthru.skipBulkUpdate = true` for materialx to [prevent the auto update](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#updating-packages-in-bulk-python-package-bulk-updates)? at least temporarily until the next openusd version
