From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.5.6 -> 0.5.7
Date: Thu, 12 Dec 2024 14:26:25 +0000
Message-ID: <362808.c2539105695@nixpkgs.nixlore.dev>
In-Reply-To: <362808@nixpkgs.nixlore.dev>
References: <362808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362808#issuecomment-2539105695
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > * The reason for it is legit: changing `uv` affects `home-assistant` and its >1k test packages. I started moving `uv` update PRs to `staging` after recommendations by the `staging` team itself.
> 
> Home Assistant tests are very lightweight. They won't overload Hydra.

I (recommended) target staging(https://github.com/NixOS/nixpkgs/pull/354450), because large rebuild but also [restricted breaking release because of 24.11 release.](https://github.com/NixOS/nixpkgs/issues/339153)
