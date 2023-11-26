From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sway: refactoring of `package` option
Date: Sun, 26 Nov 2023 13:22:13 +0000
Message-ID: <267261.c1826783541@nixpkgs.nixlore.dev>
In-Reply-To: <267261@nixpkgs.nixlore.dev>
References: <267261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267261#issuecomment-1826783541
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Furthermore, even if you set a wrapped fork, the other options will not be applied to your package.

[Ah, yeah, you're right](https://github.com/NixOS/nixpkgs/pull/270013/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22R32650). `wrapSway` would need to be changed to take the arguments the module needs so this can be done reasonably.
