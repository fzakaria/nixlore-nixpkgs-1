From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] gradle: 8.10.2 -> 8.12
Date: Fri, 27 Dec 2024 13:01:42 +0000
Message-ID: <356109.c2563681102@nixpkgs.nixlore.dev>
In-Reply-To: <356109@nixpkgs.nixlore.dev>
References: <356109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356109#issuecomment-2563681102
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ghidra build fails at [`:Debugger-rmi-trace:buildPyPackage`](https://github.com/NationalSecurityAgency/ghidra/blob/14527b015e09172bc4a24423fe3bc11391ef6af9/gradle/hasPythonPackage.gradle#L56-L60) when running pip, but I haven’t been able to figure out why.
