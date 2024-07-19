From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Fri, 19 Jul 2024 16:43:31 +0000
Message-ID: <328472.c2239618741@nixpkgs.nixlore.dev>
In-Reply-To: <328472@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#issuecomment-2239618741
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmmh I don't know why I got this from ofborg:

```
The following builds were skipped because they don't evaluate on x86_64-linux: nixosTests.jackett, nixosTests.snipe-it
```

I don't see where in the code it says that platform is not supported for those tests. They succeed locally for me at least on that platform.
