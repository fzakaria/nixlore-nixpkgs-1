From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: 1.31.2 -> 1.32.0
Date: Wed, 16 Oct 2024 12:50:39 +0000
Message-ID: <349028.c2416754852@nixpkgs.nixlore.dev>
In-Reply-To: <349028@nixpkgs.nixlore.dev>
References: <349028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349028#issuecomment-2416754852
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the patches.

`gn1924` doesn't build anymore, maybe we can use `gn` and drop the package?

Currently build of deps fails with

```
The current `lockfile` is out of date for 'dynamic_modules_rust_sdk_crate_index'. Please re-run bazel using `CARGO_BAZEL_REPIN=true` if this is expected and the lockfile should be updated.
```

@lukegb feel free to push on this PR if you like. :)
