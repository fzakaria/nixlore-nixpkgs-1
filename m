From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: keycloak
Date: Wed, 26 Jun 2024 14:27:05 +0000
Message-ID: <317418.c2191853840@nixpkgs.nixlore.dev>
In-Reply-To: <317418@nixpkgs.nixlore.dev>
References: <317418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317418#issuecomment-2191853840
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also try building KeyCloak 25.0.1 which is already packaged on master
```
nix build -L github:NixOS/nixpkgs/master#keycloak
```
