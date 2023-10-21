From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmateweather: 1.26.1 -> 1.26.2
Date: Sat, 21 Oct 2023 11:05:46 +0000
Message-ID: <262496.c1773757049@nixpkgs.nixlore.dev>
In-Reply-To: <262496@nixpkgs.nixlore.dev>
References: <262496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262496#issuecomment-1773757049
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With glib-networking I can get weather info for the first time using the mateweather-applet, before that I keep seeing `Failed to get IWIN forecast data: 6 TLS/SSL support not available; install glib-networking` in journals.

https://github.com/NixOS/nixpkgs/assets/20080233/ffdbd61d-9f7a-49cd-8d72-c541442eb285

Also moves stuff to propagated since they are in `Requires` of `mateweather.pc`.

Bot backport won't eval since 0e0b2fb549c02a48c29c3ad72a3b1e59db0a23ed is missing on 23.05.

@ofborg test mate
