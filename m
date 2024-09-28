From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: frigate requires ffmpeg-full
Date: Sat, 28 Sep 2024 00:52:52 +0000
Message-ID: <344114.c2380325648@nixpkgs.nixlore.dev>
In-Reply-To: <344114@nixpkgs.nixlore.dev>
References: <344114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344114#issuecomment-2380325648
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested `ffmpeg-headless` built with `cudaSupport`. Unfortunately, it does not support this feature (i.e., `ffmpeg -filters` does not show the filter `scale_cuda` or any of the other "_cuda" filters that are part of `ffmpeg-full`).
