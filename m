From: "cromachina" <cromachina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: poetry: Cannot use tkinter in a poetry environment
Date: Fri, 02 May 2025 15:01:09 +0000
Message-ID: <403518.c2847419040@nixpkgs.nixlore.dev>
In-Reply-To: <403518@nixpkgs.nixlore.dev>
References: <403518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403518#issuecomment-2847419040
X-GitHub-Login: cromachina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also might be wondering why I just don't use `poetry2nix` and not even deal with poetry's venv.. Well it's broken. Some dependency I want to use has a broken override (mypy?) in `poetry2nix`, so I just opted to use poetry directly 😭
