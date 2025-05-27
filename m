From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ventoy*: Questionable upstream
Date: Tue, 27 May 2025 11:32:22 +0000
Message-ID: <404663.c2912176097@nixpkgs.nixlore.dev>
In-Reply-To: <404663@nixpkgs.nixlore.dev>
References: <404663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/404663#issuecomment-2912176097
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question related to this: what should I do with my existing ventoy installation on my pendrive? Should I hope it's not that bad and keep it? Should I just do a vanilla grub install and write my own configuration? Any software which is similar which I could replace ventoy with?

Should we maybe try to nix-ify all of their intricate build scripts, weird pins and workarounds, or should we bet on `ventoy-cpio`?
