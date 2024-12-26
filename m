From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgmatic service cannot find cat or pg_dump
Date: Thu, 26 Dec 2024 01:45:00 +0000
Message-ID: <329602.c2562065742@nixpkgs.nixlore.dev>
In-Reply-To: <329602@nixpkgs.nixlore.dev>
References: <329602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329602#issuecomment-2562065742
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I just submitted https://github.com/NixOS/nixpkgs/pull/368229, that should solve this issue without adding anything to the closure for people who don't need said things :)
