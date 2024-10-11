From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to use clang to build rust packages
Date: Fri, 11 Oct 2024 01:41:09 +0000
Message-ID: <303796.c2406369242@nixpkgs.nixlore.dev>
In-Reply-To: <303796@nixpkgs.nixlore.dev>
References: <303796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303796#issuecomment-2406369242
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is still a problem. It is pretty clear where the problem is, namely, `setEnv` is too rigid and can't be overridden.
