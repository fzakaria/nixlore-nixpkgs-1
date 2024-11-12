From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Tue, 12 Nov 2024 14:30:45 +0000
Message-ID: <320146.r2429740416@nixpkgs.nixlore.dev>
In-Reply-To: <320146@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#pullrequestreview-2429740416
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to run with
```
thread 'main' panicked at /build/simplemoji-0.2.0-vendor.tar.gz/iced_winit/src/application.rs:119:10:
Create event loop: NotSupported(NotSupportedError)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
I'm not sure the runtimeDependencies are processed correctly.
