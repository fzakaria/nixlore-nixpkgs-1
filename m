From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pytestCheckHook: fix disabledTestPaths glob matching assertion
Date: Thu, 06 Mar 2025 19:08:12 +0000
Message-ID: <386491.c2704716210@nixpkgs.nixlore.dev>
In-Reply-To: <386491@nixpkgs.nixlore.dev>
References: <386491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386491#issuecomment-2704716210
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added some `passthru.tests` for `python3Packages.pytestCheckHook` to guard the functionality of the attributes. I chose the package `python3Packages.objprint` because it doesn't have additional dependencies and is implemented in pure Python, minimizing the rebuild time.

I also renamed the original commit, changing the prefix from `pytestCheckHook:` to `python3Packages.pytestCheckHook:` so that the CI would recognize it.
