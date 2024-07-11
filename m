From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Thu, 11 Jul 2024 02:21:28 +0000
Message-ID: <324585.c2221862323@nixpkgs.nixlore.dev>
In-Reply-To: <324585@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#issuecomment-2221862323
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could this work well with the [unstable updater](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/unstable-updater.nix)? gpu-screen-recorder in the past has been lacking updates in nixpkgs.

It doesn't appear to be compatible without any changes, and given that we ideally want to keep using snapshot tarballs and since there are no usable tags anyways (which appears to account for roughly 50% of unstable updater code), it's most likely easier to just script something separate.
