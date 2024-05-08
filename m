From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warp-terminal: crash when opening on wayland
Date: Wed, 08 May 2024 15:36:33 +0000
Message-ID: <309938.c2100861838@nixpkgs.nixlore.dev>
In-Reply-To: <309938@nixpkgs.nixlore.dev>
References: <309938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309938#issuecomment-2100861838
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> 21:34:28 [INFO] Running app with windowing system: Wayland
> ```

Note that native wayland support is off by default. If you have applied an override, that is crucial information.

A warp-terminal dev has stated that wayland support is explicitly still experimental and off by default for this reason. https://github.com/NixOS/nixpkgs/pull/301944#issuecomment-2073494226

Please do not open issues concerning configurations that are explicitly unsupported by upstream.
