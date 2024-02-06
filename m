From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 19:09:07 +0000
Message-ID: <286763.rc1480417792@nixpkgs.nixlore.dev>
In-Reply-To: <286763.rc1480178321@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.rc1480178321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480417792
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

Huh, so I also need to add setuptools to propagatedBuildInputs.
setuptools error doesn't occur to me due to being used in much more complex package graph (vllm)
