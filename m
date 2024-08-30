From: "malt3" <malt3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 30 Aug 2024 10:57:54 +0000
Message-ID: <338264.c2320845675@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2320845675
X-GitHub-Login: malt3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing the following issue when building `bazel_deps` of `bazel_73` on Linux amd64:

```
Server terminated abruptly (error code: 14, error message: 'Socket closed', log file: '/build/.cache/bazel/_bazel_nixbld/96c321f6d4067432c019ff2725c18acb/server/jvm.out')
```

Anyone else seeing that?

EDIT: false alarm. My disk was full. Sorry.
