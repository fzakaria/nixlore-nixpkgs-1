From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lightdm-gtk-greeter should use English layout on boot, not the one set in the installer
Date: Sat, 23 Mar 2024 19:32:50 +0000
Message-ID: <297958.c2016583320@nixpkgs.nixlore.dev>
In-Reply-To: <297958@nixpkgs.nixlore.dev>
References: <297958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297958#issuecomment-2016583320
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems like you would want a way to switch keyboard layouts from the login screen, to prevent this or the inverse (having non-english characters in your password and being unable to login).

the default lock screen used by the default nixos plasma install has a virtual keyboard built in, i presume for exactly this reason.
