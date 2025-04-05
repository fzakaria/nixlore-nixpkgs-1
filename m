From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedownloadmanager: init at 6.26.1.6177
Date: Sat, 05 Apr 2025 14:04:29 +0000
Message-ID: <396271.c2780739509@nixpkgs.nixlore.dev>
In-Reply-To: <396271@nixpkgs.nixlore.dev>
References: <396271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396271#issuecomment-2780739509
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emaryn where did that quote come from? Just interested. But with the addition of `rm [...]/qml` (edited my comment with my take on this package) I got a significant reduction: 168M -> 46M so, especially considering that nixpkgs users often have different versions of the same package in their store. I am already hitting the 1G barrier for the different rebuilds I've done of this package...

> Of course I'm just a suggestion, not a hindrance.

Yeah I get that, not trying to argue for arguing's sake here, just trying to keep the drv file and the resulting package a bit cleaner...
