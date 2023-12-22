From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: single-instance not properly working
Date: Fri, 22 Dec 2023 15:41:09 +0000
Message-ID: <276031.c1867827185@nixpkgs.nixlore.dev>
In-Reply-To: <276031@nixpkgs.nixlore.dev>
References: <276031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/276031#issuecomment-1867827185
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't currently have a NixOS system to try this on but why do you need to copy the .desktop file? Can't you just add kitty to `environment.systemPackages`?
