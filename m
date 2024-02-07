From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anytype: UI not rendering properly
Date: Wed, 07 Feb 2024 01:57:43 +0000
Message-ID: <286733.c1931112092@nixpkgs.nixlore.dev>
In-Reply-To: <286733@nixpkgs.nixlore.dev>
References: <286733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286733#issuecomment-1931112092
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting it to 0 won't disable ozone wayland, it needs to be empty.

It also appears to render fine on my end (without ozone wayland):
![image](https://github.com/NixOS/nixpkgs/assets/848000/eb40944d-5aea-43a9-beaa-a3778e0ec718)
