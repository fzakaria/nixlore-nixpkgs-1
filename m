From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: Add `pythonImportsCheckRecursive`
Date: Sun, 19 May 2024 15:23:19 +0000
Message-ID: <305128.c2119274403@nixpkgs.nixlore.dev>
In-Reply-To: <305128@nixpkgs.nixlore.dev>
References: <305128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305128#issuecomment-2119274403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just importing any directory that has __init__.py file will probably expose some edge cases and we probably don't care to fix them but we could parse the setup.cfg/pyproject.toml file, find all the entrypoints and import them.
