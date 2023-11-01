From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.setuptools-scm_7.1.0_?= =?utf-8?q?=E2=86=92_8.0.4?=
Date: Wed, 01 Nov 2023 13:57:34 +0000
Message-ID: <264820.c1789003682@nixpkgs.nixlore.dev>
In-Reply-To: <264820@nixpkgs.nixlore.dev>
References: <264820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264820#issuecomment-1789003682
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We're currently in breaking changes freeze until the 20th of November, see https://github.com/NixOS/nixpkgs/issues/258640.

As setuptools-scm is directly referenced in over 500 packages and the package would cross a major version boundary, that would be too risky.
