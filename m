From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IPX suport is broken in dosbox-x on Apple Silicon without --disable-shared configure key
Date: Mon, 08 Apr 2024 14:35:19 +0000
Message-ID: <302558.c2042921614@nixpkgs.nixlore.dev>
In-Reply-To: <302558@nixpkgs.nixlore.dev>
References: <302558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302558#issuecomment-2042921614
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Indeed it works on Linux. But it's broken on Darwin.

We have a [bug report template](https://github.com/NixOS/nixpkgs/issues/new?assignees=&labels=0.kind%3A+bug&projects=&template=bug_report.md&title=) that asks for system details, among which is your exact platform & Nixpkgs version. Having such details up-front would help.

> `ipxnet` command does not show up regardless of `ipx=true` setting.

Still cannot confirm, works on x86_64-darwin for me.

![Screenshot_macOS_2024-04-08_16:33:27](https://github.com/NixOS/nixpkgs/assets/23431373/95737af2-045d-4d5a-936c-215c462f6509)
