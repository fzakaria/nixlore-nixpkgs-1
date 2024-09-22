From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: build from source
Date: Sun, 22 Sep 2024 15:13:59 +0000
Message-ID: <308097.c2366831561@nixpkgs.nixlore.dev>
In-Reply-To: <308097@nixpkgs.nixlore.dev>
References: <308097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308097#issuecomment-2366831561
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are y’all sure you have software encoding turned on (and software decoding off) in alvr? And also that you’ve tried [f980f41](https://github.com/jopejoe1/nixpkgs/tree/f980f41dec6830b8153bef3fe052faae6fe00892)?
> 
> With those options set, alongside with the launch args mentioned on alvr troubleshooting page, 20.11.0 works fine for me on NVidia (as long as I use f980f41, since the latest commit on this PR makes ALVR segfault for me - a backtrace on lldb with coredumpctl shows it’s trying to call some inexistent symbols on the driver or something?). Pretty sure I’m on 560 Nvidia drivers too, tho I can check.

Yeah I specifically went to that commit version and downloaded it onto my computer and it still had the error. And I toggled the "force software encoding" option in ALVR and it didn't make any difference
