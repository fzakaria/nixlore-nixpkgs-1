From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg > 6.0 should have oneVPL enabled
Date: Thu, 05 Sep 2024 19:41:40 +0000
Message-ID: <303074.c2332502866@nixpkgs.nixlore.dev>
In-Reply-To: <303074@nixpkgs.nixlore.dev>
References: <303074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303074#issuecomment-2332502866
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I said, I don't have older hardware to test.

And if we were to switch, every user of ffmpeg with Intel QSV needs to add intel-media-sdk to the graphics extra packages on those older CPUs.
