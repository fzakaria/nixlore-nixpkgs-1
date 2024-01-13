From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: fix builds that override versions between 6 and 6.1
Date: Sat, 13 Jan 2024 11:45:21 +0000
Message-ID: <280706.c1890427869@nixpkgs.nixlore.dev>
In-Reply-To: <280706@nixpkgs.nixlore.dev>
References: <280706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280706#issuecomment-1890427869
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, we're already disabling aribcaption's enable flag when <6.1 in `withAribcaption`'s definition up top. The problem is that that flag is dependant on the version input from vanilla ffmpeg6-full which is 6.1...

I guess this doesn't hurt.
