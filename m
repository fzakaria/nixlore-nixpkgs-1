From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svt-av1-psy: 2.3.0-B-unstable-2025-02-02 -> 3.0.2-unstable-2025-04-21
Date: Sun, 04 May 2025 07:27:47 +0000
Message-ID: <401379.c2849057228@nixpkgs.nixlore.dev>
In-Reply-To: <401379@nixpkgs.nixlore.dev>
References: <401379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401379#issuecomment-2849057228
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those using svt-av1-psy with ffmpeg (`ffmpeg.override { svt-av1 = svt-av1-psy; }`), this update includes API changes from upstream svt-av1 3.0.0 that break ffmpeg build until this patch is applied: https://github.com/FFmpeg/FFmpeg/commit/d1ed5c06
