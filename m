From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg_4, ffmpeg_5: add patch for CVE-2023-51794
Date: Wed, 10 Jul 2024 20:09:34 +0000
Message-ID: <325662.c2221344469@nixpkgs.nixlore.dev>
In-Reply-To: <325662@nixpkgs.nixlore.dev>
References: <325662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325662#issuecomment-2221344469
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be a problem building documentation. I think it's infeasible that it could be the fault of a single-line patch to a c file, and I don't think it justifies me doing a full staging build to test whether it's an pre-existing problem on staging, but it builds fine for me when cherry-picked to `staging-next`
