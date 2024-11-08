From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.langgraph: Use correct test directory
Date: Fri, 08 Nov 2024 07:46:30 +0000
Message-ID: <354345.c2463974347@nixpkgs.nixlore.dev>
In-Reply-To: <354345@nixpkgs.nixlore.dev>
References: <354345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354345#issuecomment-2463974347
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see this in the failing darwin logs:

```
Cannot nix-instantiate `python312Packages.langgraph.passthru.tests` because:
error: attribute 'tests' in selection path 'python312Packages.langgraph.passthru.tests' not found
```

Is it something we need to fix in here?
