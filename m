From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_micromamba_1.5.8_=E2=86=92_2.0.5?=
Date: Tue, 18 Feb 2025 09:37:03 +0000
Message-ID: <381974.c2665083995@nixpkgs.nixlore.dev>
In-Reply-To: <381974@nixpkgs.nixlore.dev>
References: <381974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381974#issuecomment-2665083995
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `critical libmamba mamba binary not found.` message does not appear when the MAMBA_ROOT_PREFIX is set.

`$ MAMBA_ROOT_PREFIX=/tmp nix run '.#micromamba' info` works fine
