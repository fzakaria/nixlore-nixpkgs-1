From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-hcl2: init at 4.3.4
Date: Tue, 02 Jul 2024 16:28:40 +0000
Message-ID: <323978.c2203776472@nixpkgs.nixlore.dev>
In-Reply-To: <323978@nixpkgs.nixlore.dev>
References: <323978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323978#issuecomment-2203776472
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since pytest cannot find tests, we need to add the test directory to `pytestFlagsArray`.
> 
> ```
> pytestFlagsArray = [ "test/unit" ];
> ```
> 
> Also, the PyPI tarball may not include tests. In this case, please get the source from GitHub.

That worked, using `fetchFromGitHub` did the job. Thanks!
