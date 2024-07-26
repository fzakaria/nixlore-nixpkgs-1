From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: add amf support
Date: Fri, 26 Jul 2024 22:06:38 +0000
Message-ID: <300764.c2253571090@nixpkgs.nixlore.dev>
In-Reply-To: <300764@nixpkgs.nixlore.dev>
References: <300764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300764#issuecomment-2253571090
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

got this to work now can be tested by adding `amf-amdgpu-pro` to `hardware.graphics.extraPackages` on nixos and then running `ffmpeg -i test.mp4 -c:v hevc_amf out.mp4`
