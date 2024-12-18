From: "k3d3" <k3d3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: claude-desktop
Date: Wed, 18 Dec 2024 20:42:05 +0000
Message-ID: <366213.c2552231203@nixpkgs.nixlore.dev>
In-Reply-To: <366213@nixpkgs.nixlore.dev>
References: <366213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366213#issuecomment-2552231203
X-GitHub-Login: k3d3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in my post, the official app is for Windows and Mac. Because it is Electron based, you can build it for Linux, and I have in fact linked a Nix package that already successfully builds it natively for Linux.

Theoretically it should work on any platform that supports Electron and NAPI-RS, which would include both Linux and Mac. I can't remember what other platforms Nix supports.

Thanks for the interest though!
