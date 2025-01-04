From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: udev-rules on latest `nixpkgs-unstable`
Date: Sat, 04 Jan 2025 20:33:11 +0000
Message-ID: <370915.c2571404870@nixpkgs.nixlore.dev>
In-Reply-To: <370915@nixpkgs.nixlore.dev>
References: <370915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370915#issuecomment-2571404870
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested the PR successfully by adding alsa-utils to NixOS option services.udev.package.
