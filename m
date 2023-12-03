From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: use ffmpeg-headless, to reduce closure
Date: Sun, 03 Dec 2023 17:39:20 +0000
Message-ID: <271876.c1837548110@nixpkgs.nixlore.dev>
In-Reply-To: <271876@nixpkgs.nixlore.dev>
References: <271876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271876#issuecomment-1837548110
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does video-trimmer require headed ffmpeg (SDL, pipewire, xorg etc.)? If not, please use ffmpeg-headless.
