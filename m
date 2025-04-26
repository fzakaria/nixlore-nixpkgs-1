From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ctestCheckHook: init, {pdal,gifticlib,zynaddsubfx}: migrate to ctestCheckHook
Date: Sat, 26 Apr 2025 13:21:04 +0000
Message-ID: <379426.c2832169456@nixpkgs.nixlore.dev>
In-Reply-To: <379426@nixpkgs.nixlore.dev>
References: <379426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379426#issuecomment-2832169456
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased and added `--output-on-failure` to default flags. This is somewhat redundant  (see the comment) but I think it's less confusing to specify it explicitly, instead of relying only on `CTEST_OUTPUT_ON_FAILURE` env variable set by the CMake hook.
