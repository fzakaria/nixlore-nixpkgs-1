From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zed-editor: shrink darwin closure
Date: Mon, 30 Dec 2024 13:41:32 +0000
Message-ID: <369399.c2565501149@nixpkgs.nixlore.dev>
In-Reply-To: <369399@nixpkgs.nixlore.dev>
References: <369399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369399#issuecomment-2565501149
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `buildEnv` could probably be removed by symlinking livekit-libwebrtc's `$out/lib` into `$dev` in the install phase, any thoughts on that?

Edit: did that and moved `dev` to be the first in the outputs list, so the dev output does not have to be addressed explicitly when used in zed-editor
