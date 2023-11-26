From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamescope: 3.12.5 -> 3.13.8
Date: Sun, 26 Nov 2023 12:27:56 +0000
Message-ID: <270043.r1749335867@nixpkgs.nixlore.dev>
In-Reply-To: <270043@nixpkgs.nixlore.dev>
References: <270043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270043#pullrequestreview-1749335867
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails with

```

src/meson.build:94:18: ERROR: Include dir reshade/source does not exist.
```

Looking at https://github.com/ValveSoftware/gamescope/compare/3.12.5...3.13.8

reshade and SPIRV-Headers were added as new submodules. I assume we need to fetch reshade and add it to the source tree
