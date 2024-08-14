From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ffmpeg: add ilbc options
Date: Wed, 14 Aug 2024 00:11:15 +0000
Message-ID: <334478.c2287465453@nixpkgs.nixlore.dev>
In-Reply-To: <334478@nixpkgs.nixlore.dev>
References: <334478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334478#issuecomment-2287465453
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have a use case for this that makes it worth packaging the library for? It seems like one of the many codecs that is basically obsoleted by more modern speech codecs and I’d assume that there aren’t many files in this format lying around (but maybe an application might want to process it with FFmpeg as a library?).
