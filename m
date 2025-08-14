From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python312Packages.zarr: 2.18.7 -> 3.1.0
Date: Thu, 14 Aug 2025 00:35:44 +0000
Message-ID: <373248.c3186277029@nixpkgs.nixlore.dev>
In-Reply-To: <373248@nixpkgs.nixlore.dev>
References: <373248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373248#issuecomment-3186277029
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result

Looks like `spectral-cube` and `pvextract` are already broken on master; `halide` seems to have failed with an illegal instruction on my machine (and the build might be flaky on master as well?); and the `devShellTools` test seems to have timed out on my underpowered build?
