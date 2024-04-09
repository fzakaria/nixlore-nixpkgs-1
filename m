From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: make getOutput work again
Date: Tue, 09 Apr 2024 10:54:16 +0000
Message-ID: <301180.c2044707702@nixpkgs.nixlore.dev>
In-Reply-To: <301180@nixpkgs.nixlore.dev>
References: <301180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301180#issuecomment-2044707702
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Testing in https://hercules-ci.com/github/SomeoneSerge/nixpkgs-cuda-ci/jobs/10443.

Damn. The lock file seems wrong 🙈, I loaded it in the repl and I can still see the `outputSpecified` in there
