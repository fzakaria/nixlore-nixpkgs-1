From: "oberth-effect" <oberth-effect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.nexusformat: init at 1.0.6
Date: Wed, 21 Aug 2024 14:40:33 +0000
Message-ID: <336081.c2302219036@nixpkgs.nixlore.dev>
In-Reply-To: <336081@nixpkgs.nixlore.dev>
References: <336081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336081#issuecomment-2302219036
X-GitHub-Login: oberth-effect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added tests.

Output of `nix-shell -p nixpkgs-review --run "nixpkgs-review pr 336081"` 
```
2 packages added:
python311Packages.nexusformat (init at 1.0.6) python312Packages.nexusformat (init at 1.0.6)

...

4 packages built:
python311Packages.nexusformat python311Packages.nexusformat.dist python312Packages.nexusformat python312Packages.nexusformat.dist
```
