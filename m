From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restish: 0.20.0 -> 0.21.0
Date: Sat, 05 Jul 2025 15:19:39 +0000
Message-ID: <415468.r2990177288@nixpkgs.nixlore.dev>
In-Reply-To: <415468@nixpkgs.nixlore.dev>
References: <415468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415468#pullrequestreview-2990177288
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Passthru test is failing with:

```
restish --version returned a non-zero exit code.
panic: mkdir /homeless-shelter: operation not permitted
```

Seems like this needs a writable home directory.
