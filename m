From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediathekview: 14.2.0 -> 14.4.2
Date: Fri, 06 Jun 2025 15:51:09 +0000
Message-ID: <414385.r2905340583@nixpkgs.nixlore.dev>
In-Reply-To: <414385@nixpkgs.nixlore.dev>
References: <414385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414385#pullrequestreview-2905340583
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

running mediathek downloaded from the cache, throws:
```
Error: LinkageError occurred while loading main class mediathek.Main
        java.lang.UnsupportedClassVersionError: mediathek/Main has been compiled by a more recent version of the Java Runtime (class file version 67.0), this version of the Java Runtime only recognizes class file versions up to 65.0
```

EDIT: wanted to comment, not approve

Reviewed-by: ddogfoodd <ddogfoodd@users.noreply.github.com>
