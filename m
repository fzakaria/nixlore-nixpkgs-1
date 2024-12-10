From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: restrict media filesystem permissions
Date: Tue, 10 Dec 2024 17:01:31 +0000
Message-ID: <361627.c2532295853@nixpkgs.nixlore.dev>
In-Reply-To: <361627@nixpkgs.nixlore.dev>
References: <361627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361627#issuecomment-2532295853
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does also excluding group permissions serve a security purpose, or is it just on principle of minimizing surface area?

I guess it's the latter. I'm just following what most other NixOS services with a umask do.
