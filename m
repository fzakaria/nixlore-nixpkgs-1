From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proto: 0.46.0 -> 0.47.4
Date: Tue, 18 Mar 2025 08:00:57 +0000
Message-ID: <389877.c2732018085@nixpkgs.nixlore.dev>
In-Reply-To: <389877@nixpkgs.nixlore.dev>
References: <389877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389877#issuecomment-2732018085
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build for aarch64-linux fails with:

```
error: linker `aarch64-linux-gnu-gcc` not found
  |
  = note: No such file or directory (os error 2)
error: could not compile `serde` (build script) due to 1 previous error
```

Probably the last staging #380680 broke something in our Rust setup?

(in any case, this update won't make it worse)
