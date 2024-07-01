From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glrnvim: init at 1.4.0
Date: Mon, 01 Jul 2024 17:36:27 +0000
Message-ID: <317006.c2200689976@nixpkgs.nixlore.dev>
In-Reply-To: <317006@nixpkgs.nixlore.dev>
References: <317006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317006#issuecomment-2200689976
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`glrnvim` builds for Darwin are failing:

* https://hydra.nixos.org/build/264826359
* https://hydra.nixos.org/build/264825891

Options:
1) Darwin build is fixed.
2) Darwin is marked broken.
3) Darwin is removed from platforms.
4) Do nothing and let hydra continuously rebuild this and watch Darwin builds get even slower.
