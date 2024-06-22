From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: bambu-studio, orca-sclicer: update
Date: Sat, 22 Jun 2024 15:36:24 +0000
Message-ID: <321685.c2184076142@nixpkgs.nixlore.dev>
In-Reply-To: <321685@nixpkgs.nixlore.dev>
References: <321685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321685#issuecomment-2184076142
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Compile fails for me with the same error as @kirillrdy reported. Looks like upstream libslic3r had the same issue a while ago, which was apparently fixed: [prusa3d/PrusaSlicer#11154](https://github.com/prusa3d/PrusaSlicer/pull/11154)
> But the relevant file in our build still uses the old version.

What package would I have to update for the file to be the correct version? I looked into the `slic3r` and `prusa-slicer` packages, but they are all up-to-date.
