From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: don't add extra names to ::1
Date: Thu, 19 Dec 2024 12:19:05 +0000
Message-ID: <362132.c2553653215@nixpkgs.nixlore.dev>
In-Reply-To: <362132@nixpkgs.nixlore.dev>
References: <362132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362132#issuecomment-2553653215
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hostname implementation coming from inetutils is indeed doing the right thing.

However, I am not explicitely adding `nettools` to my systemdPackages. I assume a NixOS module is doing that. We can expect a fair share of breakage until we change this NixOS default. I'm going to dig a bit deeper to figure out what's injecting it on my system.
