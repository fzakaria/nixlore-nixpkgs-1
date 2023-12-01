From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg always throws segmentation fault at conversion
Date: Fri, 01 Dec 2023 08:56:13 +0000
Message-ID: <271313.c1835713496@nixpkgs.nixlore.dev>
In-Reply-To: <271313@nixpkgs.nixlore.dev>
References: <271313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271313#issuecomment-1835713496
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this with 8fe28ecb250fcd75ff53ebd46a04f4ca952896f0. Which revision of Nixpkgs are you on?

Also, what's the source file here? Which codecs and container?

Try `nix run github:nixos/nixpkgs/8fe28ecb250fcd75ff53ebd46a04f4ca952896f0#ffmpeg -- -i input.mp4 output.mp3`.
