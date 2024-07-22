From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] arrow-glib: fix build
Date: Mon, 22 Jul 2024 12:54:49 +0000
Message-ID: <329145.c2242890327@nixpkgs.nixlore.dev>
In-Reply-To: <329145@nixpkgs.nixlore.dev>
References: <329145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329145#issuecomment-2242890327
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport cannot happen because it depends on back-porting arrow-cpp `17.0.0`.
