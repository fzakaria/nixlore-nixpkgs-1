From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Mon, 28 Apr 2025 13:02:45 +0000
Message-ID: <402086.c2835172810@nixpkgs.nixlore.dev>
In-Reply-To: <402086@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#issuecomment-2835172810
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh that's an easy fix then.

Though I do wonder why they have such silly tests ...

```
  ["version"] {
    current.version.major == 0
    current.version.minor >= 16
    current.version.patch >= 0
  }

  ["sourceCode"] {
    current.sourceCode.homepage.startsWith("https://")
    current.sourceCode.homepage.endsWith("/")
  }
```
