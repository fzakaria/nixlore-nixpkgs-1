From: "vinnymeller" <vinnymeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klong: init at 20221212
Date: Thu, 12 Sep 2024 01:06:00 +0000
Message-ID: <341279.r2299027655@nixpkgs.nixlore.dev>
In-Reply-To: <341279@nixpkgs.nixlore.dev>
References: <341279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341279#pullrequestreview-2299027655
X-GitHub-Login: vinnymeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#category-hierarchy) is the README for the package category hierarchy

I think package should go in the `pkgs/by-name` folder instead of where it is, so instead of the current location, it would be  `pkgs/by-name/kl/klong/package.nix`

Also for the future, Aleksanaa's requested changes for the commits come from these sections: [Commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) and [Commit conventions for `pkgs`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions)
