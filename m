From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vulkaninfo doesn't work (dynamic linking problem)
Date: Sat, 02 Mar 2024 05:29:59 +0000
Message-ID: <292711.c1974319816@nixpkgs.nixlore.dev>
In-Reply-To: <292711@nixpkgs.nixlore.dev>
References: <292711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292711#issuecomment-1974319816
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vulkaninfo` will use whatever libc is in your stdenv, like any other package. Did you update your drivers to a newer nixpkgs without updating your user environment?
