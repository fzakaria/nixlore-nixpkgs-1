From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg: enable vulkan video by default
Date: Thu, 18 Jan 2024 10:08:42 +0000
Message-ID: <281631.c1898173672@nixpkgs.nixlore.dev>
In-Reply-To: <281631@nixpkgs.nixlore.dev>
References: <281631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281631#issuecomment-1898173672
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As suspected, this happens on h.264 too.

Do you have multiple GPUs in your system except the amd one perhaps? This chooses the first one arbitrarily.
