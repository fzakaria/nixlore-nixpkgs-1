From: "PedroRegisPOAR" <PedroRegisPOAR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: init at `8.4.240320`
Date: Tue, 02 Apr 2024 19:26:29 +0000
Message-ID: <299777.c2032941123@nixpkgs.nixlore.dev>
In-Reply-To: <299777@nixpkgs.nixlore.dev>
References: <299777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299777#issuecomment-2032941123
X-GitHub-Login: PedroRegisPOAR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some tests, it worked :rocket: 

```bash
export NIXPKGS_ALLOW_UNFREE=1

SHA=559ba6bb59b46ba211a4b759016925698431e165
nix run --impure github:msanft/nixpkgs/$SHA#ida-free
```
