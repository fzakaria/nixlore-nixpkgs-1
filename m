From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.ChemmineOB: fix compile error
Date: Tue, 29 Oct 2024 19:52:14 +0000
Message-ID: <351013.c2445199144@nixpkgs.nixlore.dev>
In-Reply-To: <351013@nixpkgs.nixlore.dev>
References: <351013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351013#issuecomment-2445199144
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking the Darwin issue, Watson. It looks like it's been [Mr Swig](https://github.com/NixOS/nixpkgs/blob/f24617855643c0e041a83f7f8acffeda1d71f184/pkgs/development/libraries/physics/fastnlo-toolkit/default.nix#L68) all along. I've made sure he'll be behind bars until he behaves nicely.

@ofborg build rPackages.ChemmineOB
