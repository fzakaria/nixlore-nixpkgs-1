From: "ninegua" <ninegua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to use clang to build rust packages
Date: Fri, 11 Oct 2024 02:11:24 +0000
Message-ID: <303796.c2406403054@nixpkgs.nixlore.dev>
In-Reply-To: <303796@nixpkgs.nixlore.dev>
References: <303796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303796#issuecomment-2406403054
X-GitHub-Login: ninegua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok, how have you tried setting the CC? Have you tried overriding rustc's stdenv to clangStdenv?

If you read the source code of `setEnv`, it gets CC from environment, but it gets `HOST_CC` from `pkgsBuildHost.stdenv.cc`, which is not something a user can easily have control over.
