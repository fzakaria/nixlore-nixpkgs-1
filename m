From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 20:04:40 +0000
Message-ID: <385636.c2692883237@nixpkgs.nixlore.dev>
In-Reply-To: <385636@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#issuecomment-2692883237
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re clang, I've seen them using it in their official ArchLinux's PKGBUILD, hence I thought it'd be a good approach to use that as well: https://github.com/k4yt3x/video2x/blob/master/packaging/arch/PKGBUILD#L22

Keeping the default build closure small is also a huge plus in packaging, unless there are visible bugs with a gcc-built video2x, there aren't really much benefit following their choice here.
