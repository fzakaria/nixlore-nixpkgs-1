From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal iso does not include git
Date: Tue, 09 Jul 2024 22:28:56 +0000
Message-ID: <325170.c2218838616@nixpkgs.nixlore.dev>
In-Reply-To: <325170@nixpkgs.nixlore.dev>
References: <325170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325170#issuecomment-2218838616
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Steps to reproduce the behavior:
>
> 1. Boot minimal installation media
> 2. Proceed with standard installation steps until nixos-install
> 3.  nixos-install --flake github:user/repo#host fails

Does the minimal iso enable Flakes? I would have expected that command to error out, and hint that Flakes is an experimental feature.
