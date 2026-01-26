From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amazon-ssm-agent: 3.3.2299.0 -> 3.3.2958.0
Date: Mon, 26 Jan 2026 18:41:40 +0000
Message-ID: <410381.c3801128347@nixpkgs.nixlore.dev>
In-Reply-To: <410381@nixpkgs.nixlore.dev>
References: <410381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410381#issuecomment-3801128347
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, right now, I'm having a hard time to make `amazon-ssm-agent` pass tests even on nixpkgs master (on Hydra).  [`x86`](https://hydra.nixos.org/build/320455993#tabs-buildsteps) after a few retries, but [`aarch64`](https://hydra.nixos.org/build/320455994#tabs-buildsteps) seems stubborn.  And they're blocking the `nixos-unstable` channel now.
