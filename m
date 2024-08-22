From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-24.05] stdenv: make sure the `env-vars` file created is not world readable
Date: Thu, 22 Aug 2024 19:43:11 +0000
Message-ID: <332347.c2305504335@nixpkgs.nixlore.dev>
In-Reply-To: <332347@nixpkgs.nixlore.dev>
References: <332347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332347#issuecomment-2305504335
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backported ##335593 for the Darwin issue, this should be good to go.
