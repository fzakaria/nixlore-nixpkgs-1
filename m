From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixosTests.activation-etc-overlay-{im,}mutable on aarch64-linux
Date: Sun, 25 Feb 2024 18:18:05 +0000
Message-ID: <291398.c1963019458@nixpkgs.nixlore.dev>
In-Reply-To: <291398@nixpkgs.nixlore.dev>
References: <291398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/291398#issuecomment-1963019458
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://github.com/brauner/move-mount-beneath/blob/d3d16c0d7766eb1892fcc24a75f8d35df4b0fe45/move-mount.c#L545 fails on aarch64, which somehow results in unmounting /etc entirely.
