From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Nvidia] obs-studio: nvenc not working
Date: Tue, 18 Feb 2025 16:45:11 +0000
Message-ID: <382666.c2666270112@nixpkgs.nixlore.dev>
In-Reply-To: <382666@nixpkgs.nixlore.dev>
References: <382666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382666#issuecomment-2666270112
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the issue by adding `autoAddDriverRunpath`
https://github.com/VeilSilence/nixpkgs/commit/560d62a7dd9e5cc3ad831f1534375bfa0b2cb8cf
There is also two options to enable/disable building with NVENC :
    "ENABLE_NVENC" for the native obs-nvenc
    "ENABLE_FFMPEG_NVENC" for the ffmpeg-provided nvenc
Should we add one of this also?
