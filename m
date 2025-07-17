From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airgorah: init at 0.7.3
Date: Thu, 17 Jul 2025 23:28:40 +0000
Message-ID: <340720.c3085825694@nixpkgs.nixlore.dev>
In-Reply-To: <340720@nixpkgs.nixlore.dev>
References: <340720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340720#issuecomment-3085825694
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

running `sudo airgorah`
gives this error

```
thread 'main' panicked at src/main.rs:13:18:
Could not initialize gtk4: BoolError { message: "Failed to initialize GTK", filename: "/build/airgorah-0.7.3-vendor/gtk4-0.8.2/src/rt.rs", function: "gtk4::rt::init", line: 158 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```


trying again with the suggested flag:

```
RUST_BACKTRACE=1 sudo airgorah 

thread 'main' panicked at src/main.rs:13:18:
Could not initialize gtk4: BoolError { message: "Failed to initialize GTK", filename: "/build/airgorah-0.7.3-vendor/gtk4-0.8.2/src/rt.rs", function: "gtk4::rt::init", line: 158 }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

```

please @Bot-wxt1221  look into it more
