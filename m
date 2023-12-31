From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ff2mpv-go: use 'PATH' to invoke 'mpv'
Date: Sun, 31 Dec 2023 14:30:24 +0000
Message-ID: <276742.r1799663799@nixpkgs.nixlore.dev>
In-Reply-To: <276742@nixpkgs.nixlore.dev>
References: <276742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276742#pullrequestreview-1799663799
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

build fails with `       > /nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux/setup: line 114: wrapProgram: command not found`
You must add `makeWrapper` to `nativeBuildInputs`
