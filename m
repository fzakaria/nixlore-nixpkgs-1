From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/conduwuit: drop useless `user` and `group` option
Date: Mon, 24 Feb 2025 19:54:52 +0000
Message-ID: <384844.c2679503878@nixpkgs.nixlore.dev>
In-Reply-To: <384844@nixpkgs.nixlore.dev>
References: <384844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384844#issuecomment-2679503878
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could swear I had reported this already. ~(Or maybe it was `nixos/ollama`)~

Instead of removing them, what if we add another option, like "dynamicUser" (or even a wider "sandboxed") and not allow (asserting) both options to be used together?
