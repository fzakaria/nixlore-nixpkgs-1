From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/locate: nobody group not working for database updates
Date: Mon, 20 Jan 2025 23:07:51 +0000
Message-ID: <375343.c2603341087@nixpkgs.nixlore.dev>
In-Reply-To: <375343@nixpkgs.nixlore.dev>
References: <375343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375343#issuecomment-2603341087
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you mean the `services.locate` module, i have been using it without any problems, but with `plocate` as my package.

its probably not the most popular module, but i'm not sure whether there is really nobody else that uses it, or whether the people that use it mostly replaced `locate` with the other packages, because it is known for being pretty slow and limited
