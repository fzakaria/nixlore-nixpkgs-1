From: "YvanDaSilva" <YvanDaSilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_1_24: 1.24.3 -> 1.24.4
Date: Tue, 17 Jun 2025 06:42:38 +0000
Message-ID: <414366.c2979134156@nixpkgs.nixlore.dev>
In-Reply-To: <414366@nixpkgs.nixlore.dev>
References: <414366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414366#issuecomment-2979134156
X-GitHub-Login: YvanDaSilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katexochen @squat this PR was merged into staging, it includes several security vulnerability fixes.
AFAICT, staging was not merged into master. This has been 2 weeks already, is this expected?

```
go1.24.4 (released 2025-06-05) includes security fixes to the crypto/x509, net/http, and os packages, as well as bug fixes to the linker, the go command, and the hash/maphash and os packages. See the [Go 1.24.4 milestone](https://github.com/golang/go/issues?q=milestone%3AGo1.24.4+label%3ACherryPickApproved) on our issue tracker for details.
```

Not sure if this still applies, but shouldn't it have been merged to master?
https://github.com/NixOS/rfcs/pull/26
