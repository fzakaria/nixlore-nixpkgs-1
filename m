From: "jjpe" <jjpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam crashes when opened
Date: Tue, 19 Dec 2023 12:19:38 +0000
Message-ID: <275384.c1862657940@nixpkgs.nixlore.dev>
In-Reply-To: <275384@nixpkgs.nixlore.dev>
References: <275384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275384#issuecomment-1862657940
X-GitHub-Login: jjpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added `steam` to `environment.systemPackages` in my `/etc/nixos/configuration.nix` file.

Thing is, my most recent `nixos rebuild switch` must have broken things, because it was working yesterday.
