From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pglive: init at 0.8.2
Date: Sun, 09 Mar 2025 20:03:48 +0000
Message-ID: <383022.c2709044367@nixpkgs.nixlore.dev>
In-Reply-To: <383022@nixpkgs.nixlore.dev>
References: <383022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383022#issuecomment-2709044367
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It builds on mine. Weird.

try `nix-build -A python3Packages.pglive.src --check`
