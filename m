From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pinocchio: fix strict deps
Date: Mon, 12 Aug 2024 16:46:59 +0000
Message-ID: <334116.c2284484447@nixpkgs.nixlore.dev>
In-Reply-To: <334116@nixpkgs.nixlore.dev>
References: <334116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334116#issuecomment-2284484447
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not relevant to this change, but can this really be right…?

```nix
  pythonImportsCheck = lib.optionals (!pythonSupport) [
    "pinocchio"
  ];
```
