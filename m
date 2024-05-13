From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixStatic: build with `withAWS` option
Date: Mon, 13 May 2024 23:03:25 +0000
Message-ID: <307675.c2108947365@nixpkgs.nixlore.dev>
In-Reply-To: <307675@nixpkgs.nixlore.dev>
References: <307675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307675#issuecomment-2108947365
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm assuming the parameter is set that way for a reason. You should be able to do something like this:

```nix
# default.nix
pkgs.nixStatic.override { withAWS = true; }
```
