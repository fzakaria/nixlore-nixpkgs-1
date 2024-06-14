From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Aria2 module settings
Date: Fri, 14 Jun 2024 20:07:03 +0000
Message-ID: <303429.c2168686416@nixpkgs.nixlore.dev>
In-Reply-To: <303429@nixpkgs.nixlore.dev>
References: <303429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303429#issuecomment-2168686416
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting `error: The option 'services.aria2.settings' is used but not defined.` on the latest nixos-unstable.
Was this meant to happen? From a brief look, it seems that `services.aria2.settings` should be defined with some default values.
@timhae
