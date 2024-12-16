From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] buildPythonPackage, buildPythonApplication: support `__structuredAttrs = true`
Date: Mon, 16 Dec 2024 22:26:00 +0000
Message-ID: <347194.rc1887659127@nixpkgs.nixlore.dev>
In-Reply-To: <347194.rc1865435395@nixpkgs.nixlore.dev>
References: <347194@nixpkgs.nixlore.dev> <347194.rc1865435395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347194#discussion_r1887659127
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/compat-helpers.sh b/pkgs/development/interpreters/python/compat-helpers.sh

#360466 simplifies handling of `disabledTests` inside the `pytestCheckHook` implementation. However, we still need to address the Bash-expansion issue of flags attributes like `disabledTests`, `disabledTestPaths`, `pytestFlagsArray`.
