From: "henryrgithub" <henryrgithub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Fri, 28 Feb 2025 20:28:59 +0000
Message-ID: <367695.c2691492865@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2691492865
X-GitHub-Login: henryrgithub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've gotten it to build a couple of times on 64GB with Nix limited to one build at a time, with nothing else significant running the lowest available RAM I got to was 4GB IIRC. I made a little python script just to track it 😬. Still haven't gotten models to cooperate with it, but things have been moving fast.

Hope it gets merged soon, it's been fun following the progress!
