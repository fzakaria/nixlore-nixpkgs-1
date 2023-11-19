From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium/electron/element-desktop on wayland fails to find libEGL.so
Date: Sun, 19 Nov 2023 22:02:21 +0000
Message-ID: <268490.c1817991394@nixpkgs.nixlore.dev>
In-Reply-To: <268490@nixpkgs.nixlore.dev>
References: <268490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268490#issuecomment-1817991394
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my workaround is `export LD_LIBRARY_PATH=$(nix build --print-out-paths --no-link nixpkgs#libGL)/lib`
