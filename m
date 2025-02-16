From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Sun, 16 Feb 2025 05:05:15 +0000
Message-ID: <380546.c2661248231@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546#issuecomment-2661248231
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am testing this build on rk3588, this build flag has been proved work on armbian. however, still not work on nixos, v4l2 decoder detected and capable of h264 decoding, yet the media filter did not select the v4l2VideoDecoder.
