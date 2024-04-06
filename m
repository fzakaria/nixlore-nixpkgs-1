From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.pybind11: 2.11.1 -> 2.12.0
Date: Sat, 06 Apr 2024 20:10:34 +0000
Message-ID: <299864.c2041182815@nixpkgs.nixlore.dev>
In-Reply-To: <299864@nixpkgs.nixlore.dev>
References: <299864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299864#issuecomment-2041182815
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK thanks for the links - I think what caused the issue was that `staging` without this PR didn't eval so ofborg couldn't compute the different attributes. I rebased and removed my `ansible-pylibssh` commit, to clean the PR. Will merge after eval finishes, I don't expect it to build, as I said earlier.
