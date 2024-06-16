From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/passthru: improve sanctioned use of installCheckPhase
Date: Sun, 16 Jun 2024 04:53:37 +0000
Message-ID: <319087.c2171045815@nixpkgs.nixlore.dev>
In-Reply-To: <319087@nixpkgs.nixlore.dev>
References: <319087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319087#issuecomment-2171045815
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should create a `versionInstallCheckHook` that will take care of all the details that you try to explain here, and we can instruct users to simply read the shell code of the hook if they want to know the details of how we ignore the environment etc.
