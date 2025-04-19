From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.qt6gtk2
Date: Sat, 19 Apr 2025 14:25:21 +0000
Message-ID: <399907.c2816727935@nixpkgs.nixlore.dev>
In-Reply-To: <399907@nixpkgs.nixlore.dev>
References: <399907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399907#issuecomment-2816727935
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemo-C Maybe your `qt6gtk2` dependency is introduced by home manager and you only apply the overlay to system nixpkgs?
