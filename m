From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gnome.zenity (cross-compile to aarch64-linux)
Date: Sat, 25 Nov 2023 13:36:02 +0000
Message-ID: <269706.c1826315936@nixpkgs.nixlore.dev>
In-Reply-To: <269706@nixpkgs.nixlore.dev>
References: <269706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269706#issuecomment-1826315936
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is just a build-time dependency – it is needed for `ffado.bin` but is not actually used by runtime closure.
