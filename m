From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kodiPackages.sendtokodi: requires insecure youtube-dl, breaks stable
Date: Fri, 12 Jul 2024 14:09:53 +0000
Message-ID: <326548.c2225669201@nixpkgs.nixlore.dev>
In-Reply-To: <326548@nixpkgs.nixlore.dev>
References: <326548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326548#issuecomment-2225669201
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sure

`youtube-dl` code was *never* even used or executed in the entire life of this package in `nixpkgs` anyways, so all one has to do is remove `youtube-dl` from [this](https://github.com/NixOS/nixpkgs/blob/a046c1202e11b62cbede5385ba64908feb7bfac4/pkgs/applications/video/kodi/addons/sendtokodi/default.nix#L31) line and everything will be fine

@Mynacol please go ahead and create a PR and it will be much appreciated :bow:
