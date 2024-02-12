From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sillytavern: init at 1.11.5
Date: Mon, 12 Feb 2024 18:36:47 +0000
Message-ID: <287908.c1939315728@nixpkgs.nixlore.dev>
In-Reply-To: <287908@nixpkgs.nixlore.dev>
References: <287908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287908#issuecomment-1939315728
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried running this package locally but the wrapper script doesn't appear to be installed correctly:

```
$ nix shell github:aikooo7/nixpkgs/add-sillytavern#sillytavern
$ sillytavern
sillytavern: command not found
```
