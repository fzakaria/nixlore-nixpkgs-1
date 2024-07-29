From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3-venv broken
Date: Mon, 29 Jul 2024 14:27:22 +0000
Message-ID: <330583.c2256095759@nixpkgs.nixlore.dev>
In-Reply-To: <330583@nixpkgs.nixlore.dev>
References: <330583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330583#issuecomment-2256095759
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could fix this issue in nix by patching venv so it sets `PYTHONPATH` correctly in `activate` script.
Though I feel like venv should do this by itself and maybe it would be better to fix it upstream?
