From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable v4l2 video decoder for hardware acceleratation on aarch64
Date: Sun, 16 Feb 2025 07:41:48 +0000
Message-ID: <380546.c2661300553@nixpkgs.nixlore.dev>
In-Reply-To: <380546@nixpkgs.nixlore.dev>
References: <380546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380546#issuecomment-2661300553
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

manualy setting use_vaapi = ! stdenv.hostplatform.isx86_64
to avoide conflict of setting both use_vaapi=true and use_v4l2_codec=true.
This draft is a test pr mainly on linux_aarch64 platform.
