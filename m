From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-open-6.16-rc1-575.57.08
Date: Wed, 23 Jul 2025 18:21:34 +0000
Message-ID: <416023.c3109657947@nixpkgs.nixlore.dev>
In-Reply-To: <416023@nixpkgs.nixlore.dev>
References: <416023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416023#issuecomment-3109657947
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@me-it-is Appears to be https://github.com/NVIDIA/open-gpu-kernel-modules/issues/881
The drivers available on the latest nixos-unstable should include fixes, if you can't update then you can copy the derivation to your own configuration using `nvidiaPackages.mkDriver`.

@Krutonium That looks like https://github.com/NixOS/nixpkgs/issues/412299, newer driver are compatible, but if you're on stable you either need to stay on an older kernel or like above import the derivation to your own configuration.
