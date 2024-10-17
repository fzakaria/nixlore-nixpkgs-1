From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate requires ffmpeg-full
Date: Thu, 17 Oct 2024 17:33:53 +0000
Message-ID: <344114.c2420116125@nixpkgs.nixlore.dev>
In-Reply-To: <344114@nixpkgs.nixlore.dev>
References: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114#issuecomment-2420116125
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can think of lots of reasons why users may not have a choice of graphics card, or people may already have NVIDIAs for various reasons.

Anyway, an option to choose the ffmpeg package is a pragmatic solution. The example in the doc could be with `ffmpeg-full` - this would point users in the right direction.
