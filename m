From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] footage: init at 1.3.2
Date: Sun, 25 Aug 2024 10:58:23 +0000
Message-ID: <336976.c2308780639@nixpkgs.nixlore.dev>
In-Reply-To: <336976@nixpkgs.nixlore.dev>
References: <336976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336976#issuecomment-2308780639
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when trying to load a video i get

```
thread 'main' panicked at src/widgets/preview.rs:212:14:
called `Result::unwrap()` on an `Err` value: BoolError { message: "Failed to find element factory with name 'gtk4paintablesink' for creating element", filename: "/build/footage-1.3.2-vendor.tar.gz/gstreamer/src/element_factory.rs", function: "gstreamer::element_factory::ElementBuilder::build::{{closure}}", line: 260 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
``` 

tried different things but without luck :( can you help me with this @jtojnar ?
