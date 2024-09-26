From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/privatebin: init module & privatebin: init at 1.7.4
Date: Thu, 26 Sep 2024 18:06:13 +0000
Message-ID: <344014.c2377614753@nixpkgs.nixlore.dev>
In-Reply-To: <344014@nixpkgs.nixlore.dev>
References: <344014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344014#issuecomment-2377614753
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it possible to add options to manually configure the database (e.g. if it is located on another server) and the ability to disable php-fpm configuration (e.g. if nginx-unit is used)?
Is it possible to remove the recommended settings for the nginx server? They may conflict if the user makes additional settings himself.
