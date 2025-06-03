From: "robwithhair" <robwithhair@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mongodb: Does not build with Nix Darwin
Date: Tue, 03 Jun 2025 11:43:20 +0000
Message-ID: <404246.c2934847558@nixpkgs.nixlore.dev>
In-Reply-To: <404246@nixpkgs.nixlore.dev>
References: <404246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404246#issuecomment-2934847558
X-GitHub-Login: robwithhair
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I hit this one today myself.  Even just running the following failed on darwin arm:
```
> nix-shell -p mongodb
```
