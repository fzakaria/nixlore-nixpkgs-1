From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unixODBCDrivers.psql: replace with pkgs.psqlodbc, fix qtbase build
Date: Mon, 05 Aug 2024 05:42:23 +0000
Message-ID: <332329.c2268215969@nixpkgs.nixlore.dev>
In-Reply-To: <332329@nixpkgs.nixlore.dev>
References: <332329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332329#issuecomment-2268215969
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval on Darwin is broken, not sure we want to do anything about that? Do we even have Qt6 consumers on Darwin?
