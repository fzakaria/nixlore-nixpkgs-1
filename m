From: "max-baz" <max-baz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: build from source
Date: Mon, 22 Jul 2024 12:52:46 +0000
Message-ID: <319579.c2242885791@nixpkgs.nixlore.dev>
In-Reply-To: <319579@nixpkgs.nixlore.dev>
References: <319579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319579#issuecomment-2242885791
X-GitHub-Login: max-baz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to update sha256 value, fix `crossNpmArchExt` to always include the arm64 platform suffix, and I also added a .desktop file to make it easier to launch it on demand.

Here's the actual code: https://github.com/maximbaz/dotfiles/commit/d7d460a8e14ce20e291f30ae0f96dda52bef9a3d

Hope that helps :slightly_smiling_face:
