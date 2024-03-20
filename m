From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ffmpeg on darwin (aarch64) can't encode libaom-av1
Date: Wed, 20 Mar 2024 19:49:46 +0000
Message-ID: <297478.c2010498176@nixpkgs.nixlore.dev>
In-Reply-To: <297478@nixpkgs.nixlore.dev>
References: <297478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297478#issuecomment-2010498176
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sounds like a bug in libaom, not ffmpeg. Keep in mind that ffmpeg is merely the tool to cobble together independent AV libraries into one unified interface.

libx264 had a similar issue a while back, could be a similar cause: https://github.com/NixOS/nixpkgs/issues/271313

cc @reckenrode
