From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sharedown: unbreak build, sitespeed-io: unbreak build, add `passthru.updateScript`, 27.3.1 -> 33.0.0
Date: Thu, 15 Feb 2024 11:54:35 +0000
Message-ID: <288928.c1945949174@nixpkgs.nixlore.dev>
In-Reply-To: <288928@nixpkgs.nixlore.dev>
References: <288928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288928#issuecomment-1945949174
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg times out (1h limit) because it has to build `chromium` as well.
This is because I merged `chromium` only a few hours before creating this PR and thus `chromium` hasn't been built by hydra.nixos.org yet back then.

@ofborg eval

Result of `nixpkgs-review pr 288928` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- sharedown
- sitespeed-io
