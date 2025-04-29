From: "bioball" <bioball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Tue, 29 Apr 2025 14:47:13 +0000
Message-ID: <402086.c2839209649@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2839209649
X-GitHub-Login: bioball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For 0.28.2, it should be -DcommitId=8bd738ec0b707cf11c8a1b8a816d497a9cd28c7d.

It should be the short commit id; in this case it's `8bd738ec`.

Here's a one-liner that gives you the commit id of a release version (requires pkl to already be installed): 

```bash
pkl eval -x 'import("pkl:release").current.commitId' pkl:base
```
