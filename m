From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.qtile: 0.29.0 -> 0.31.0 and python313Packages.qtile-extras: 0.29.0 -> 0.31.0
Date: Tue, 07 Jan 2025 12:07:36 +0000
Message-ID: <371737.c2575123197@nixpkgs.nixlore.dev>
In-Reply-To: <371737@nixpkgs.nixlore.dev>
References: <371737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371737#issuecomment-2575123197
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into issues when running qtile-extras test suite on X11:
```
FAILED test/widget/test_githubnotifications.py::test_githubnotifications_logging[1-x11-False-githubnotification_manager0-expected0] - assert []
= 1 failed, 314 passed, 1 skipped, 80 deselected, 2 xfailed, 60 warnings in 124.88s (0:02:04) =
```

The tests seem flaky, one test can sometimes fail, but it's not the same one when it does
