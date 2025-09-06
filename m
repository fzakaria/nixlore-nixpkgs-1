From: "zyklotomic" <zyklotomic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncu (nsight_compute) fails in finding nsight-compute directory
Date: Sat, 06 Sep 2025 03:26:31 +0000
Message-ID: <288059.c3260301003@nixpkgs.nixlore.dev>
In-Reply-To: <288059@nixpkgs.nixlore.dev>
References: <288059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288059#issuecomment-3260301003
X-GitHub-Login: zyklotomic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonner16  did you symlink to inside `/opt/nvidia`? I couldn't figure out how to have it symlink into the `-bin` directory inside the derivation.

your comment was very helpful for me, was able to get `ncu` working with `/opt/nvidia`, thanks!
