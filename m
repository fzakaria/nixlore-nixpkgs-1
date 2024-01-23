From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stirling PDF
Date: Tue, 23 Jan 2024 20:22:56 +0000
Message-ID: <282169.c1906859667@nixpkgs.nixlore.dev>
In-Reply-To: <282169@nixpkgs.nixlore.dev>
References: <282169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282169#issuecomment-1906859667
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See if this helps you.. https://discourse.nixos.org/t/overriding-the-jdk-for-gradle-in-a-nix-flake/36541/2 or this discussion from the top (concerning java apps)... #278518

Thanks for the pointers, though the second thing linked is my own post :)

I finally managed to figure out how to fix the jar timestamps, so I'll open a PR adding the package
