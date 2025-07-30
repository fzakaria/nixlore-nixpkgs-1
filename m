From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] genei-fonts: init
Date: Wed, 30 Jul 2025 07:14:14 +0000
Message-ID: <424306.r3070185706@nixpkgs.nixlore.dev>
In-Reply-To: <424306@nixpkgs.nixlore.dev>
References: <424306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424306#pullrequestreview-3070185706
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been playing with this locally and here's more feedback:

1. Why not using `pkgs/by-name/ge/genei-fonts` ?
2. I am wondering if it wouldn't be a good idea to have one file per font. WDYT ?
3. Is using `symlinkJoin` a good practice when it comes to provide multiple fonts at once ?
