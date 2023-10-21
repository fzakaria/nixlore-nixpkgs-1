From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mdhtml: init at 0.2.2
Date: Sat, 21 Oct 2023 18:07:59 +0000
Message-ID: <261671.c1773881420@nixpkgs.nixlore.dev>
In-Reply-To: <261671@nixpkgs.nixlore.dev>
References: <261671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261671#issuecomment-1773881420
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's obligatory just yet, but a lot of packages tend to go into the new by-name

You don't need to do this now, there will be a later pr that moves everything possible via a script so don't bother for this pr, when you do another init just put it into pkgs/by-name since you don't have to edit the all-packages.nix
