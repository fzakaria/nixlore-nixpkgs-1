From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/encrypted-dns-server: init
Date: Thu, 29 May 2025 09:41:22 +0000
Message-ID: <411530.c2918865350@nixpkgs.nixlore.dev>
In-Reply-To: <411530@nixpkgs.nixlore.dev>
References: <411530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411530#issuecomment-2918865350
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal is indeed to enable integration tests from the package itself.

In `nixpkgs`, you'll find many examples:

```
rg 'nixosTests' pkgs/by-name/
```
