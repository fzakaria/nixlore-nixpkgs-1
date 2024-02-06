From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.openai-triton: remove ptxas --version call when built without cuda support
Date: Tue, 06 Feb 2024 16:29:50 +0000
Message-ID: <286763.rc1480175973@nixpkgs.nixlore.dev>
In-Reply-To: <286763.patch.e0f4814f0e53@nixpkgs.nixlore.dev>
References: <286763@nixpkgs.nixlore.dev> <286763.patch.e0f4814f0e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286763#discussion_r1480175973
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch b/pkgs/development/python-modules/openai-triton/0001-ptxas-disable-version-key-for-non-cuda-targets.patch

I don't know if upstream still copies `ptxas` to the `site-packages`, but maybe we could add and upstream a logic to detect the availability of `ptxas`. In the past they have been open to changes that make cuda (more) optional
