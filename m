From: "nyanmisaka" <nyanmisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jellyfin-ffmpeg: use regular ffmpeg
Date: Sun, 10 Nov 2024 08:32:22 +0000
Message-ID: <354936.c2466640062@nixpkgs.nixlore.dev>
In-Reply-To: <354936@nixpkgs.nixlore.dev>
References: <354936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354936#issuecomment-2466640062
X-GitHub-Login: nyanmisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nyanmisaka thanks a bunch! I will add the ones not already in our headless ffmpeg to the jellyfin variant.
> 
> I'm a bit confused by `chromaprint`, `libxml`, `libzvbi` and `libshaderc`, what are those used for?

`chromaprint`: [intro-skipper](https://github.com/intro-skipper/intro-skipper) plugin, detect and label video intros and outros based on audio
`libxml`: a basic support library to parse XML format text, such as Dash demuxer/muxer needs it
`libzvbi`: a VBI decoding library which can be used to decode DVB teletext pages and teletext subtitles.
`libshaderc`: required by `libplacebo` and ffmpeg to compile Vulkan GLSL shaders. Its alternative is `--enable-libglslang`.
