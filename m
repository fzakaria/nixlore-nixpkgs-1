From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Sun, 12 Oct 2025 06:48:19 +0000
Message-ID: <377643.c3393994632@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643#issuecomment-3393994632
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the current lmms latest commit if withOptionals=true we need to clone a wine git repo and patch https://github.com/LMMS/lmms/blob/807751dc4dce53583ecf4140b67a5dc343c789a7/plugins/VstBase/CMakeLists.txt#L55

After this change I am able to build lmms with withOptionals=true https://github.com/mio-19/nurpkgs/blob/c5a0d1d1ae08a63a99378c26c91a5af45ac0ba17/pkgs/lmms/0001-wine-path-patch.patch https://github.com/mio-19/nurpkgs/blob/c5a0d1d1ae08a63a99378c26c91a5af45ac0ba17/pkgs/lmms/package.nix#L40
