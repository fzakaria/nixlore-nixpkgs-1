From: "oneingan" <oneingan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mailhog
Date: Mon, 28 Oct 2024 18:47:27 +0000
Message-ID: <350878.c2442366555@nixpkgs.nixlore.dev>
In-Reply-To: <350878@nixpkgs.nixlore.dev>
References: <350878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350878#issuecomment-2442366555
X-GitHub-Login: oneingan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a nix-bisect this was the result:

```
First bad found! Here it is: 350a819a36b585257d7ed19f07ab6169e4a0cd35
```

https://github.com/NixOS/nixpkgs/commit/350a819a36b585257d7ed19f07ab6169e4a0cd35
