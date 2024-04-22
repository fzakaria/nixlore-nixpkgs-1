From: "zebreus" <zebreus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autopsy: init at 4.21.0
Date: Mon, 22 Apr 2024 19:52:45 +0000
Message-ID: <305130.c2070836239@nixpkgs.nixlore.dev>
In-Reply-To: <305130@nixpkgs.nixlore.dev>
References: <305130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305130#issuecomment-2070836239
X-GitHub-Login: zebreus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I marked sourceProvenance for `binaryNativeCode`. While most dependencies are JAR files with precompiled bytecode, the release also contains some precompiled native binaries, mostly for windows, but also some ELF files for linux (listed below). I suspect some of the jar files to also contain compiled native code.

```
platform/modules/lib/amd64/linux/libjnidispatch-nb.so
autopsy/markmckinnon/Export_Srudb_Linux
autopsy/markmckinnon/parse_prefetch_linux
autopsy/modules/lib/amd64/libheifconvert.so
autopsy/modules/lib/x86_64/libheifconvert.so
```
