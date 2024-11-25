From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `flutterPackages-source.*.engine`: no `/out/host_*/gen/` in engine output?
Date: Mon, 25 Nov 2024 15:58:34 +0000
Message-ID: <358937.c2498412599@nixpkgs.nixlore.dev>
In-Reply-To: <358937@nixpkgs.nixlore.dev>
References: <358937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/358937#issuecomment-2498412599
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hm. I think it probably should be removed by default, like it currently is, but have an option to keep it, since it doesn't currently seem necessary in order to build apps in general (release mode), but it does seem necessary in order to use the actual flutter tool to iterate on debug builds in a dev shell. it would indeed save space on most end users' computers, using apps built with the stripped down engine output.

just how heavy is that folder anyways? how much of an improvement is achieved by removing it in the first place?
