From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quartoMinimal: 1.4.550 -> 1.4.551
Date: Thu, 07 Mar 2024 13:49:17 +0000
Message-ID: <293660.c1983546641@nixpkgs.nixlore.dev>
In-Reply-To: <293660@nixpkgs.nixlore.dev>
References: <293660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293660#issuecomment-1983546641
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on linux and macOS (both x86_64) and everything seems to be working fine. Just have these warnings:

```
⚠️  The `--unstable` flag is deprecated and will be removed in Deno 2.0. Use granular `--unstable-*` flags instead.
Learn more at: https://docs.deno.com/runtime/manual/tools/unstable_flags
⚠️  The `Deno.dlopen` API was used with `--unstable` flag. The `--unstable` flag is deprecated and will be removed in Deno 2.0. Use granular `--unstable-ffi` instead.
Learn more at: https://docs.deno.com/runtime/manual/tools/unstable_flags
```

while compiling documents. But I guess this is something for upstream to deal with?
