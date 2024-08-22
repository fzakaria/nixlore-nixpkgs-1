From: "xamino" <xamino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.recipe-scrapers: 14.56.0 -> 15.0.0, mealie: 1.5.16 -> 1.5.19
Date: Thu, 22 Aug 2024 13:27:40 +0000
Message-ID: <332206.c2304675750@nixpkgs.nixlore.dev>
In-Reply-To: <332206@nixpkgs.nixlore.dev>
References: <332206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332206#issuecomment-2304675750
X-GitHub-Login: xamino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mealie recipe scraping currently is broken because it is using 14.56, it would require 15.0.0 to pass again, see also: https://github.com/mealie-recipes/mealie/issues/4061
