From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [24.05] Build failure: ffmpeg_7-full
Date: Sun, 18 Aug 2024 05:46:45 +0000
Message-ID: <335351.c2295123016@nixpkgs.nixlore.dev>
In-Reply-To: <335351@nixpkgs.nixlore.dev>
References: <335351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335351#issuecomment-2295123016
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to update my channel and that seemed to fix the issue.
For flake update using `nix flake update` and non-flakes use `nix-channel --update`.
