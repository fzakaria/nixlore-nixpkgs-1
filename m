From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg_7-full: Enable xev{d,e} on Darwin systems
Date: Wed, 31 Jul 2024 22:43:21 +0000
Message-ID: <328428.c2261579929@nixpkgs.nixlore.dev>
In-Reply-To: <328428@nixpkgs.nixlore.dev>
References: <328428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328428#issuecomment-2261579929
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do understand the idea behind `ffmpeg_full` TBH. If you build it with *everything* enabled then at least all the individual components build (and pass tests?), that gives some confidence as to any individual withFeature working.

As for the flags, I personally override `libopus`, `lame`, `nonFreeLicensing`, `fdkaacExtlib` and `fdk_aac` on top of `ffmpeg_full`. Just really convenient to never need to rebuild ffmpeg because there's a new format I want to use it with. If the feature flags go away would there still be a `*_full`? Would it still be possible to build an ffmpeg with a specific set of features?
