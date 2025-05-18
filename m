From: "nmouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_curl-impersonate_0.8.0_=E2=86=92_0.8.2?=
Date: Sun, 18 May 2025 17:46:15 +0000
Message-ID: <369972.c2889119373@nixpkgs.nixlore.dev>
In-Reply-To: <369972@nixpkgs.nixlore.dev>
References: <369972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369972#issuecomment-2889119373
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now, curl-impersonate compiles without errors: https://github.com/GGG-KILLER/nixpkgs/pull/5 (the fix is ugly but I just wanted to show that we can get it to compile).

It is now possible to move on to correcting the postInstall (which I commented out) and on the integration with python3Packages.curl-cffi.
