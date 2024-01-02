From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlelf: init at 0.3
Date: Tue, 02 Jan 2024 12:04:07 +0000
Message-ID: <278142.c1873943879@nixpkgs.nixlore.dev>
In-Reply-To: <278142@nixpkgs.nixlore.dev>
References: <278142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278142#issuecomment-1873943879
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
sqlelf> substituteStream(): WARNING: pattern '/bin/ls' doesn't match anything in file 'tests/__init__.py'
sqlelf> substituteStream(): WARNING: pattern '/bin/cat' doesn't match anything in file 'tests/__init__.py'
sqlelf> substituteStream(): WARNING: pattern '/bin/cat' doesn't match anything in file 'tests/test_cli.py'
sqlelf> substituteStream(): WARNING: pattern '/bin/ls' doesn't match anything in file 'tests/test_examples.py'
sqlelf> substituteStream(): WARNING: pattern '/bin/cat' doesn't match anything in file 'tests/test_examples.py'
```

Okay, let's tackle this differently. Maybe we can nudge @fzakaria to resolve these from `PATH` and backport that patch?
