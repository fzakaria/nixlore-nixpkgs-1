From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wgpu: init at 22.1.0
Date: Tue, 08 Oct 2024 03:40:17 +0000
Message-ID: <345248.c2398728743@nixpkgs.nixlore.dev>
In-Reply-To: <345248@nixpkgs.nixlore.dev>
References: <345248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345248#issuecomment-2398728743
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not fix https://github.com/NixOS/nixpkgs/issues/344689. It only packages the command‐line tools, not the [wgpu-native](https://github.com/gfx-rs/wgpu-native) headers and library requested in that issue. As a result, the package name is also somewhat misleading (perhaps `wgpu-tools`?).
