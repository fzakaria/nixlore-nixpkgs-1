From: "jankrejci" <jankrejci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxPackages.nvidia_x11
Date: Wed, 03 Apr 2024 15:39:26 +0000
Message-ID: <301221.c2034952681@nixpkgs.nixlore.dev>
In-Reply-To: <301221@nixpkgs.nixlore.dev>
References: <301221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301221#issuecomment-2034952681
X-GitHub-Login: jankrejci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I forgot, this is the other thing that needed to be fixed, but there is a pending PL for that. But still, it is needed to revert the upper-mentioned commit to installing `nixGLNvidia` successfully, as it complains that `bsdtar` is not available.
