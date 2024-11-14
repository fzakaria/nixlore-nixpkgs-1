From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.dbus-next: skip flaky test
Date: Thu, 14 Nov 2024 11:18:08 +0000
Message-ID: <355880.c2476080499@nixpkgs.nixlore.dev>
In-Reply-To: <355880@nixpkgs.nixlore.dev>
References: <355880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355880#issuecomment-2476080499
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly I could not reproduce the error you set out to fix, but in `nixpkgs-review` I'm seeing `FAILED test/test_fd_passing.py::test_high_level_service_fd_passing - PermissionError: [Errno 1] Operation not permitted`, also for Python 3.12.
