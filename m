From: "chewblacka" <chewblacka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Decent Sampler VST Error
Date: Sat, 30 Nov 2024 13:52:58 +0000
Message-ID: <349256.c2508969736@nixpkgs.nixlore.dev>
In-Reply-To: <349256@nixpkgs.nixlore.dev>
References: <349256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349256#issuecomment-2508969736
X-GitHub-Login: chewblacka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's actually a `bitwig-studio` issue not a `decent-sampler` issue per se. `bitwig-studio` was missing the `libnghttp2` library needed to read the `decent-sampler` vst files. I've put in a PR to `bitwig-studio` which fixes the issue (tested as working).
