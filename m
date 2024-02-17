From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Sat, 17 Feb 2024 12:31:03 +0000
Message-ID: <286763.rc1493329365@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1486453413@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1486453413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1493329365
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

I don't quite understand why we should depend on ptxas version for cache key, if we aren't using it?
If it may break like that, it is also broken upstream.
