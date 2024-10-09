From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zed-editor: 0.155.2 -> 0.156.0
Date: Wed, 09 Oct 2024 19:04:41 +0000
Message-ID: <347546.c2403177826@nixpkgs.nixlore.dev>
In-Reply-To: <347546@nixpkgs.nixlore.dev>
References: <347546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347546#issuecomment-2403177826
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> versionCheckHook: /nix/store/h5r28xmw17c5jvf2nym1y5nkl2mqvb42-zed-editor-0.156.0/bin/zed-editor was not found, or is not an executable
> ```

The package needs to set `versionCheckProgram` to point to `$out/bin/zeditor`
