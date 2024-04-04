From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: libpeas2 cannot find lua lgi package
Date: Thu, 04 Apr 2024 22:35:12 +0000
Message-ID: <301380.c2038376650@nixpkgs.nixlore.dev>
In-Reply-To: <301380@nixpkgs.nixlore.dev>
References: <301380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301380#issuecomment-2038376650
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is because `gnome-builder` depends on `libpeas2`.

I am currently bisecting it but it goes slow without https://github.com/timokau/nix-bisect/issues/25.
