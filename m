From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] `lima`: 0.22.1 -> 1.0.1 (also fixes `vz`)
Date: Wed, 13 Nov 2024 18:58:02 +0000
Message-ID: <355729.r2434164613@nixpkgs.nixlore.dev>
In-Reply-To: <355729@nixpkgs.nixlore.dev>
References: <355729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355729#pullrequestreview-2434164613
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! The [Go `Virtualization.framework` library](https://github.com/Code-Hex/vz) they use has availability checks up to macOS 15, so I think `apple-sdk_15` is the best choice here for full functionality.
