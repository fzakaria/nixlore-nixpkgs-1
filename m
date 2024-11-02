From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: disable xev{e,d} when under 7.1
Date: Sat, 02 Nov 2024 20:40:47 +0000
Message-ID: <353198.c2453121279@nixpkgs.nixlore.dev>
In-Reply-To: <353198@nixpkgs.nixlore.dev>
References: <353198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353198#issuecomment-2453121279
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was added in https://github.com/NixOS/nixpkgs/pull/52453#issuecomment-450206408, “more codecs/containers for input and more processing possibilities, which seems sane for the rich video transcoder” – which I think would generally go against our modern advice.

@Atemu Does NVIDIA / AMD hardware‐accelerated encoding work with the stock FFmpeg? I think that’s the main thing we shouldn’t break, since I expect a lot of people will want fast encoding when using Handbrake. CUDA filters or whatever seem like something we can do without here.
