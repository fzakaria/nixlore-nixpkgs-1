From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg_7: add support for MPEG-5 EVC en/decoding
Date: Thu, 11 Apr 2024 13:47:32 +0000
Message-ID: <303165.c2049734698@nixpkgs.nixlore.dev>
In-Reply-To: <303165@nixpkgs.nixlore.dev>
References: <303165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303165#issuecomment-2049734698
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

xevd appears to be broken on non-x86 platforms. Please mark them as such and disable them in ffmpeg when `!stdenv.hostPlatform.isx86`.
