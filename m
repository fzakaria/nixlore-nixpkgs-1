From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] irrd: 4.3.0.post1 -> 4.4.2
Date: Fri, 01 Dec 2023 10:35:13 +0000
Message-ID: <271179.rc1411911489@nixpkgs.nixlore.dev>
In-Reply-To: <271179.rc1411270495@nixpkgs.nixlore.dev>
References: <271179@nixpkgs.nixlore.dev> <271179.rc1411270495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271179#discussion_r1411911489
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ariadne/remove-opentracing.patch b/pkgs/development/python-modules/ariadne/remove-opentracing.patch

There is an include in `tests/asgi/conftest.py` which prevents us from running any tests at all if opentracing is not installed
