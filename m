From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] beamPackages.mixRelease: deterministic erlang builds
Date: Fri, 01 Dec 2023 03:27:45 +0000
Message-ID: <271288.c1835397042@nixpkgs.nixlore.dev>
In-Reply-To: <271288@nixpkgs.nixlore.dev>
References: <271288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271288#issuecomment-1835397042
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, @mattpolzin . I have created [a PR](https://github.com/NixOS/nixpkgs/pull/271350) for deterministic Elixir builds.

After that PR is merged, we should do something on this PR:
1. [x] add the [logic for `result/erts-13.2.2.4/bin/start`](https://github.com/NixOS/nixpkgs/blob/fcbfef1e431e5fcdd400a7650b04a11699ebdb38/pkgs/development/beam-modules/mix-release.nix#L139) back.
2. [x] remove outdated comments at the footer of source code.

> Although it's a bit late, I really appreciate you mentioning the 'deterministic' option. It's like a light in the darkness.
