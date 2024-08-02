From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Fri, 02 Aug 2024 12:06:21 +0000
Message-ID: <328428.r2215438194@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#pullrequestreview-2215438194
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Okay, I think clearly I’ll have to write up my position on the feature flags in another issue sometime. For now though let’s get this merged.

Result of `nixpkgs-review pr 328428` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- handbrake

  7 packages built:

- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man

Result of `nixpkgs-review pr 328428` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

Result of `nixpkgs-review pr 328428` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

Reviewed-by: emilazy <emilazy@users.noreply.github.com>
