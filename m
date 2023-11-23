From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] exiftool: 12.68 -> 12.70
Date: Thu, 23 Nov 2023 20:31:56 +0000
Message-ID: <269341.c1824881360@nixpkgs.nixlore.dev>
In-Reply-To: <269341@nixpkgs.nixlore.dev>
References: <269341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269341#issuecomment-1824881360
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package failed to build:
>
> * photofield

It's already broken on the base branch:

```
[...]
Building subPackage .                                                                                                                                                                                                                         
# github.com/pyroscope-io/godeltaprof/internal/pprof                                                                                                                                                                                          
vendor/github.com/pyroscope-io/godeltaprof/internal/pprof/delta_mutex.go:25:20: undefined: runtime_cyclesPerSecond                                                                                                                            
vendor/github.com/pyroscope-io/godeltaprof/internal/pprof/proto.go:400:8: undefined: runtime_expandFinalInlineFrame
error: builder for '/nix/store/sz3mli2mxbqdy40ama9gafgv6jpnhbj9-photofield-0.11.0.drv' failed with exit code 1;
```
