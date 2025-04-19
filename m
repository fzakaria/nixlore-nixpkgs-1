From: "Atemo-C" <Atemo-C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kdePackages.qt6gtk2
Date: Sat, 19 Apr 2025 14:31:52 +0000
Message-ID: <399907.c2816730060@nixpkgs.nixlore.dev>
In-Reply-To: <399907@nixpkgs.nixlore.dev>
References: <399907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399907#issuecomment-2816730060
X-GitHub-Login: Atemo-C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@Atemo-C](https://github.com/Atemo-C) Maybe your `qt6gtk2` dependency is introduced by home manager and you only apply the overlay to system nixpkgs?

Ah, I completely forgot about that! Silly mistake on my part. This was indeed it. Thank you!
