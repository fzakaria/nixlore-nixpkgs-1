From: "natebrunette" <natebrunette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin build failure: elmPackage.elm
Date: Fri, 24 May 2024 18:57:30 +0000
Message-ID: <297775.c2130177600@nixpkgs.nixlore.dev>
In-Reply-To: <297775@nixpkgs.nixlore.dev>
References: <297775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297775#issuecomment-2130177600
X-GitHub-Login: natebrunette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to install with devbox and am not familiar with nix. Is there any workaround?

Edit: I was able to specify the package this way

```
"packages": ["github:NixOS/nixpkgs/23.11#elmPackages.elm"]
```
