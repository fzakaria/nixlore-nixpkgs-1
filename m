From: "marcusramberg" <marcusramberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Wed, 30 Apr 2025 17:39:12 +0000
Message-ID: <402086.c2842805651@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2842805651
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't this be wrapping java? When I build and try to run it I get 
```
[nix-shell:~/.cache/nixpkgs-review/pr-402086]$ ./results/pkl-aarch64-linux/bin/pkl
./results/pkl-aarch64-linux/bin/pkl: line 3: exec: java: not found
```
