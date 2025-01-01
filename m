From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-trustme-1.2.0
Date: Wed, 01 Jan 2025 12:54:54 +0000
Message-ID: <369359.c2566997764@nixpkgs.nixlore.dev>
In-Reply-To: <369359@nixpkgs.nixlore.dev>
References: <369359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369359#issuecomment-2566997764
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is not an issue with `python3.11-trustme`, it's a result of `ceph` having to frankenstein together a Python environment that accommodates its dependencies requirements (which breaks the `trustme` definition, which assumes mainline dependencies). In short, this is a duplicate of #359723, and should be/stay closed.
