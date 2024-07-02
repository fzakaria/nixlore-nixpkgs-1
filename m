From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cant upgrade to unstable nixos
Date: Tue, 02 Jul 2024 19:33:07 +0000
Message-ID: <324116.c2204191099@nixpkgs.nixlore.dev>
In-Reply-To: <324116@nixpkgs.nixlore.dev>
References: <324116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324116#issuecomment-2204191099
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in the second picture is caused by a package that was broken in `nixpkgs`, mindustry. I believe a fix has been implemented and has already reached the unstable channel, if you can update the channels, and in the first picture, you didn't call `nixos-rebuild` with sudo.
