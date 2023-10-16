From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: delete unused paths in source tarball
Date: Mon, 16 Oct 2023 10:26:01 +0000
Message-ID: <261285.c1764173709@nixpkgs.nixlore.dev>
In-Reply-To: <261285@nixpkgs.nixlore.dev>
References: <261285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261285#issuecomment-1764173709
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully compiled `ungoogled-chromium` on `x86_64-linux` and validated that it runs properly manually (but also ran the VM test).

The `tar.zstd` is reproducible as far as I know.
I tested it on multiple different systems (including one `aarch64-linux`) multiple times yesterday.

And a few minutes ago again due to the `zstd -T0` -> `zstd -T$NIX_BUILD_CORES` change.
