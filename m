From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia Driver fails to build
Date: Thu, 30 Nov 2023 18:15:20 +0000
Message-ID: <271035.c1834308187@nixpkgs.nixlore.dev>
In-Reply-To: <271035@nixpkgs.nixlore.dev>
References: <271035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271035#issuecomment-1834308187
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My last guess is that the libva pkgconfig is messed up in some way, try building `nix build nixpkgs#pkgsi686Linux.libva^dev -L` and then checking the content of `./result-dev/lib/pkgconfig/libva.pc`
