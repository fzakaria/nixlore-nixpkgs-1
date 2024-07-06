From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Sat, 06 Jul 2024 17:09:33 +0000
Message-ID: <272380.c2211821973@nixpkgs.nixlore.dev>
In-Reply-To: <272380@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#issuecomment-2211821973
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed #325076 for the `fdroidserver` issue, which does indeed seem to be that `buildPythonPackage` is currently broken for `format = "setuptools"` right now. The armitage build failure on aarch64-darwin is also unrelated, that's caused by nokogiri failing to compile due to `-Wincompatible-function-pointer-types` and happens on `master` too. So there are no failures related to this PR.
