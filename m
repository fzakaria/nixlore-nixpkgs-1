From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mk-python-derivation: avoid conversion of disabledTestPaths list to string
Date: Mon, 27 Jan 2025 17:31:55 +0000
Message-ID: <377266.c2616458254@nixpkgs.nixlore.dev>
In-Reply-To: <377266@nixpkgs.nixlore.dev>
References: <377266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377266#issuecomment-2616458254
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also against removing the TODO comment for `disabledTests`

TODO note is removed because it doesn't make a sense anymore. It actually suggest add `escapeShellArgs` to `disabledTests` which we don't want.
