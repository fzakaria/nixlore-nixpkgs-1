From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php8{1..3}Extensions.soap: fix tests
Date: Thu, 03 Oct 2024 08:01:45 +0000
Message-ID: <345893.c2390772290@nixpkgs.nixlore.dev>
In-Reply-To: <345893@nixpkgs.nixlore.dev>
References: <345893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345893#issuecomment-2390772290
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the tests depending on `localhost`, setting `__darwinAllowLocalNetworking = true;` should resolve it.
