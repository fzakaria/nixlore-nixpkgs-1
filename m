From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't depend on ffmpeg-full
Date: Fri, 22 Nov 2024 00:45:21 +0000
Message-ID: <271863.c2492643501@nixpkgs.nixlore.dev>
In-Reply-To: <271863@nixpkgs.nixlore.dev>
References: <271863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271863#issuecomment-2492643501
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still need cudaLLVM for frigate with nvidia hwaccel. https://github.com/NixOS/nixpkgs/issues/344114

If that is not in the cards, then we must provide ffmpeg-full to users who configure nvidia hwaccel.
