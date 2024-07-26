From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: enable additional encoders
Date: Fri, 26 Jul 2024 23:56:41 +0000
Message-ID: <330056.c2253658459@nixpkgs.nixlore.dev>
In-Reply-To: <330056@nixpkgs.nixlore.dev>
References: <330056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330056#issuecomment-2253658459
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds acceptable, especially considering that you likely already have libaom in your final closure via libavif.

Searching around, I gathered from discussions that aom has greater compression efficiency for avif purposes and that SVT-AV1 has odd resolution and memory limitations. I have sadly not found any data on this despite my best efforts.
