From: "ealap" <ealap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: Add native build using graalvm
Date: Thu, 08 May 2025 11:15:43 +0000
Message-ID: <404324.c2862682444@nixpkgs.nixlore.dev>
In-Reply-To: <404324@nixpkgs.nixlore.dev>
References: <404324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404324#issuecomment-2862682444
X-GitHub-Login: ealap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to build this now :(
```
[1/8] Initializing...                                                                                    (0.0s @ 0.15GB)
Error: Polyglot version compatibility check failed.
Your Java runtime '24.0.1+9-jvmci-b01' with native-image feature version '24.2.1' is incompatible with polyglot version '24.1.2'.
Update the org.graalvm.polyglot versions to at least '24.2.1' to resolve this.
```
I'm not quite sure but does this mean nixpkgs' `graalvm-ce` version is not compatible with pkl's lockfiles anymore? I see an [update from 23 to 24](https://github.com/NixOS/nixpkgs/pull/393210/files) was recently merged. 

cc: @bioball
