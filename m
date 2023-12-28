From: "hummeltech" <hummeltech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mapnik: unstable-2022-10-18 -> unstable-2023-11-28
Date: Thu, 28 Dec 2023 16:53:53 +0000
Message-ID: <277128.c1871341029@nixpkgs.nixlore.dev>
In-Reply-To: <277128@nixpkgs.nixlore.dev>
References: <277128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277128#issuecomment-1871341029
X-GitHub-Login: hummeltech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Hmm, yes I see that. I am not having any issues building it locally, and the [logs](https://logs.ofborg.org/?attempt_id=441ea9d0-3a5f-4dbd-a679-224d48cb4f13&key=nixos%2Fnixpkgs.277128) are not showing any errors (which could indicate a visit by the `OOM Killer`). I have added a commit in order to attempt the build with `enableParallelBuilding` disabled, which is what previous versions of `Mapnik` did in order to build certain targets which required more RAM. And since the `x86_64-darwin` builds (which use `-j1`) are all building successfully, I think this might be a valid path. I cannot think of anything else to try at this time.~
