From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpu-screen-recorder: unstable-2024-07-05 -> 4.1.2
Date: Sun, 18 Aug 2024 08:46:51 +0000
Message-ID: <335546.c2295181221@nixpkgs.nixlore.dev>
In-Reply-To: <335546@nixpkgs.nixlore.dev>
References: <335546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335546#issuecomment-2295181221
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to note, we are also moving back to the major/minor/patch version format, since I found out that gpu-screen-recorder does have a version number in its meson file, which gets updated in lockstep with gpu-screen-recorder-gtk.
