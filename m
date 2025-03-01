From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: servo
Date: Sat, 01 Mar 2025 18:02:02 +0000
Message-ID: <386088.c2692345365@nixpkgs.nixlore.dev>
In-Reply-To: <386088@nixpkgs.nixlore.dev>
References: <386088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386088#issuecomment-2692345365
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue originates in the attrs python package, but was fixed 7 months ago in https://github.com/python-attrs/attrs/commit/da2333cd37747d692d5c78b0c94bd400ff883a9a.

To fix this upstream a bump to attrs would be required here: https://github.com/web-platform-tests/wpt/blob/master/tools/third_party/attrs/.git_archival.txt#L4

Upstream already an issue https://github.com/web-platform-tests/wpt/issues/47124
