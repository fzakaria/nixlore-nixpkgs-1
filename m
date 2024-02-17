From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pianoteq stopped working with Pipewire after upgrade to Nixos-23-11
Date: Sat, 17 Feb 2024 20:09:15 +0000
Message-ID: <277373.c1950297552@nixpkgs.nixlore.dev>
In-Reply-To: <277373@nixpkgs.nixlore.dev>
References: <277373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277373#issuecomment-1950297552
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in the mean time I switched to Flakes and updated my system to 01885a071465e223f8f6897. To my surprise, Pianoteq now happily connects to Pipewire sound server, so I can no longer reproduce the issue. I guess we should close it.
