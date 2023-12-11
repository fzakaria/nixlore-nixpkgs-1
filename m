From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformsh: 4.10.0 -> 4.11.4
Date: Mon, 11 Dec 2023 22:04:27 +0000
Message-ID: <273601.c1850964696@nixpkgs.nixlore.dev>
In-Reply-To: <273601@nixpkgs.nixlore.dev>
References: <273601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273601#issuecomment-1850964696
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can run the script manually with:
```
nix-shell maintainers/scripts/update.nix --argstr package platformsh
```

The bot does run them after a while.
