From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Sat, 15 Feb 2025 23:46:16 +0000
Message-ID: <367695.c2661150315@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2661150315
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's almost the same as with the original branch. I can build ollama, but `rocmSupport = true;` requires much more resources, so I can't yet verify if it fails or not. Currently I'm building on a fleet of 128Gb machines with zram swap set to half the ram size, 2 jobs on each, hopefully that will work.
