From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Wed, 01 Jan 2025 14:58:59 +0000
Message-ID: <367695.c2567040571@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2567040571
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still dealing with heap corruption when training. If I haven't root caused it soon I'll have to put up a reproducer repo and ask for help :sweat_smile: 

Scared it's an issue with the SDMA transfers making it hard to debug with normal tools which aren't going to be aware any memory access happened.
