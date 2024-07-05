From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Fri, 05 Jul 2024 21:35:57 +0000
Message-ID: <324585.c2211439031@nixpkgs.nixlore.dev>
In-Reply-To: <324585@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#issuecomment-2211439031
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes since last push:

- Rebased onto current `master` to resolve `gpu-screen-recorder-gtk`-related conflicts (diff from last time without rebase noise available [here](https://github.com/NixOS/nixpkgs/compare/032e70533b134ea30c0359886dcdec547134dbdd..03363893bdc348c943aa5fe3e009ef6e1f8cffd4)).
- Update `gpu-screen-recorder-gtk` in lockstep. This includes returning to an un-"tagged" revision to match `gpu-screen-recorder`.
- Switch `gpu-screen-recorder-gtk` to the Meson build system (direct result of previous entry).
- Return to tarball downloading for `gpu-screen-recorder-gtk` as originally requested by the maintainer in #268443.
- Uprev from 2024-07-04 to 2024-07-05.
