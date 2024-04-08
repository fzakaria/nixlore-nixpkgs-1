From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: otel-desktop-viewer
Date: Mon, 08 Apr 2024 22:12:06 +0000
Message-ID: <301925.c2043728320@nixpkgs.nixlore.dev>
In-Reply-To: <301925@nixpkgs.nixlore.dev>
References: <301925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301925#issuecomment-2043728320
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can try to clone the repository, update the module and apply the patch in the derivation.

Which repository and which module? Do you mean the [_CtrlSpice/otel-desktop-viewer_](https://github.com/CtrlSpice/otel-desktop-viewer) GitHub repository that [mentions the `go-m1cpu` Go module in its _go.mod_ file](https://github.com/CtrlSpice/otel-desktop-viewer/blob/af38ec47a37564e5f03b6d9cefa20b2422033e03/go.mod#L20), or do you mean the _NixOS/nixpkgs_ repository, introducing another "patches" entry?

https://github.com/NixOS/nixpkgs/blob/ff0dbd94265ac470dda06a657d5fe49de93b4599/pkgs/by-name/ot/otel-desktop-viewer/package.nix#L20
