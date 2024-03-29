From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scalene: init at 1.5.38
Date: Fri, 29 Mar 2024 17:28:39 +0000
Message-ID: <293107.c2027524498@nixpkgs.nixlore.dev>
In-Reply-To: <293107@nixpkgs.nixlore.dev>
References: <293107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293107#issuecomment-2027524498
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added

```
  disabledTestPaths = [
    # remove on next update
    # Failing Darwin-specific tests that were subsequently removed from the source repo.
    "tests/test_coverup_35.py"
    "tests/test_coverup_42.py"
    "tests/test_coverup_43.py"
  ];
```

as the failing tests are no longer in the source repo. There are also some test warnings; I'll file a PR against the scalene sources to fix.
