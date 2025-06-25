From: "Jonas-Sander" <Jonas-Sander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/paperless: Endless loading / service not responding after some usage
Date: Wed, 25 Jun 2025 14:42:45 +0000
Message-ID: <419274.c3005055989@nixpkgs.nixlore.dev>
In-Reply-To: <419274@nixpkgs.nixlore.dev>
References: <419274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419274#issuecomment-3005055989
X-GitHub-Login: Jonas-Sander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, sorry, these logs were from using it when `services.paperless.database.createLocally = false;`. I tried it as well with PostgreSQL some other time and had the same locking up of paperless but not the `database is locked` issue I think. That (`database is locked`) was what originally got me to try the `database.createLocally` option in the first place.   
Sorry for the confusion! :)
