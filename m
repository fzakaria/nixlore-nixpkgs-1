From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] gitbutler: init at 0.10.11
Date: Tue, 20 Feb 2024 08:16:13 +0000
Message-ID: <289664.c1953683518@nixpkgs.nixlore.dev>
In-Reply-To: <289664@nixpkgs.nixlore.dev>
References: <289664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289664#issuecomment-1953683518
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works quite well 👍 Better than the deb-based package (#289131).
> 
> That said, I'm a bit unsure about the `bin/gitbutler-app`, where-as the released version is named `bin/git-butler`. I couldn't figure out where in the release process this new name is applied, but it might be a good idea to align the Nix output with the released naming. Renaming in fixup could be enough if there is no proper way to do it.

Good point - I've renamed the binary to `git-butler`.
