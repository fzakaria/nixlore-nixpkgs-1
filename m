From: "gcleroux" <gcleroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazecor: add wayland support
Date: Tue, 14 May 2024 01:41:31 +0000
Message-ID: <295447.c2109118669@nixpkgs.nixlore.dev>
In-Reply-To: <295447@nixpkgs.nixlore.dev>
References: <295447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295447#issuecomment-2109118669
X-GitHub-Login: gcleroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amesgen 

TL;DR

I have been running `Bazecor` on [river](https://codeberg.org/river/river) `v0.3.0` for weeks now and haven't encountered a single startup crash. I'm pretty sure it was a compositor problem and not actually `Bazecor` that was responsible for the crash since it hasn't been updated in months. See https://github.com/NixOS/nixpkgs/pull/295447#discussion_r1599244459

I feel like enabling the `wayland` flags by default is the way to go going forward.
