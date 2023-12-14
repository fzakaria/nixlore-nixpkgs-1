From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-23.11] nixos/nebula: 1.7.2 -> 1.8.0
Date: Thu, 14 Dec 2023 01:20:45 +0000
Message-ID: <274114.c1854952121@nixpkgs.nixlore.dev>
In-Reply-To: <274114@nixpkgs.nixlore.dev>
References: <274114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274114#issuecomment-1854952121
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marked as draft while we discuss: isn't this technically a breaking behavior change?

I kind of wonder if we should keep this in unstable. I wonder how many people will get bit by Nebula only coming up after the tunnel is up because they depended on that behavior somehow (the previous behavior was the process coming up).
