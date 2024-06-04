From: "msanft" <msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python/hooks/python-imports-check-hook: use $python output if existing
Date: Tue, 04 Jun 2024 14:49:32 +0000
Message-ID: <304741.c2147733797@nixpkgs.nixlore.dev>
In-Reply-To: <304741@nixpkgs.nixlore.dev>
References: <304741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304741#issuecomment-2147733797
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we'd add a default output to the import check hook it should probably be python, not py. And then packages with the py output should probably be normalized, if they want to use the hook.

Did so.
