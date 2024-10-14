From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: steam(?)
Date: Mon, 14 Oct 2024 10:24:28 +0000
Message-ID: <348369.c2410732915@nixpkgs.nixlore.dev>
In-Reply-To: <348369@nixpkgs.nixlore.dev>
References: <348369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348369#issuecomment-2410732915
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>you somehow have something that pulls in pixman.dev in your hardware.graphics.packages, so maybe try getting rid of whatever that is.

weird, I use nixos-hardware for gpu
