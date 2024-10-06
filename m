From: "dschrempf" <dschrempf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: MTPLAYER
Date: Sun, 06 Oct 2024 14:50:38 +0000
Message-ID: <331844.c2395467457@nixpkgs.nixlore.dev>
In-Reply-To: <331844@nixpkgs.nixlore.dev>
References: <331844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331844#issuecomment-2395467457
X-GitHub-Login: dschrempf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just had a short look. The package uses gradle, but we need to initialize the gradle project manually (this has not been done in the repo). The build instructions are here (German): https://github.com/xaverW/MTPlayer/blob/master/build-infos/build.txt

Instructions about Gradle projects in Nixpkgs: https://nixos.org/manual/nixpkgs/unstable/#gradle
