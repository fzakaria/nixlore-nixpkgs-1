From: "a-kenji" <a-kenji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ngx: 2.15.3 -> 2.16.1
Date: Wed, 21 May 2025 11:32:36 +0000
Message-ID: <408942.c2897609855@nixpkgs.nixlore.dev>
In-Reply-To: <408942@nixpkgs.nixlore.dev>
References: <408942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408942#issuecomment-2897609855
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 

Can you run:
```
 nix build .#nixosTests.paperless
```
?

It seems to fail for me.

Edit:

A rerun fixed the issue. The first run had a failed paperless unit.
