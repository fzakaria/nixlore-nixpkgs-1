From: "konradmalik" <konradmalik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 7.5.0 -> 7.6.0
Date: Tue, 21 May 2024 17:04:46 +0000
Message-ID: <313133.c2123067673@nixpkgs.nixlore.dev>
In-Reply-To: <313133@nixpkgs.nixlore.dev>
References: <313133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313133#issuecomment-2123067673
X-GitHub-Login: konradmalik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running this (and version before it - 7.5.0) fails with:
```
/nix/store/q20a4ddxq0612xp19mdnijcwdxwifvdj-openjdk-headless-21+35/bin/java: error while loading shared libraries: libjli.so: cannot open shared object file: No such file or directory
```
At least on x86_64-linux.

Version 7.4.0 worked fine.
