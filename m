From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lean4: `lake build` does not complete successfully by default
Date: Sun, 31 May 2026 07:14:03 +0000
Message-ID: <409490.c4586027046@nixpkgs.nixlore.dev>
In-Reply-To: <409490@nixpkgs.nixlore.dev>
References: <409490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409490#issuecomment-4586027046
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These steps are working on latest nixpkgs so this issue has been fixed
```
nix-shell --pure -p lean4
lake init
lake build
```
