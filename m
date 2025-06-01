From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: 2.2.0 -> 2.4.0
Date: Sun, 01 Jun 2025 10:07:46 +0000
Message-ID: <412046.c2926958221@nixpkgs.nixlore.dev>
In-Reply-To: <412046@nixpkgs.nixlore.dev>
References: <412046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412046#issuecomment-2926958221
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot convert images with this version. I'm seeing the following in the output

```
thread 'main' panicked at /build/switcheroo-2.4.0-vendor/tokio-1.44.2/src/fs/mod.rs:310:11:
there is no reactor running, must be called from the context of a Tokio 1.x runtime
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
