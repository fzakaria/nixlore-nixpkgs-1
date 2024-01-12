From: "felixalbrigtsen" <felixalbrigtsen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] heimdal: 7.8.0 -> 7.8.0-unstable-2023-11-29, large cleanup
Date: Fri, 12 Jan 2024 12:46:54 +0000
Message-ID: <273807.c1889100084@nixpkgs.nixlore.dev>
In-Reply-To: <273807@nixpkgs.nixlore.dev>
References: <273807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273807#issuecomment-1889100084
X-GitHub-Login: felixalbrigtsen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem to pass on MacOS now.

Result of `nixpkgs-review pr 273807` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- heimdal
- heimdal.dev
- heimdal.info
- heimdal.man
