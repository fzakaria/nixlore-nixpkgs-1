From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-24.11] linux_xanmod, linux_xanmod_latest: 2025-02-08 updates
Date: Thu, 13 Feb 2025 14:16:14 +0000
Message-ID: <381721.c2656730519@nixpkgs.nixlore.dev>
In-Reply-To: <381721@nixpkgs.nixlore.dev>
References: <381721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381721#issuecomment-2656730519
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @Shawn8901 I'm sorry for that. I think you need to backport your removal PR to stable so you wouldn't get pinged in the future

I know, I already added the label to the old PR, just waiting for someone to merge it ( https://github.com/NixOS/nixpkgs/pull/381732 )


About the maintainership: I am (sadly) not planning to move back in using xanmod, if so I would more build a downstream flake and maybe work on making a better experience for downstream kernels.
That is IMHO the better long term solution for nixpks.
