From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.beautifulsoup4: disable failing tests
Date: Sat, 31 May 2025 12:48:33 +0000
Message-ID: <412660.c2925149816@nixpkgs.nixlore.dev>
In-Reply-To: <412660@nixpkgs.nixlore.dev>
References: <412660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412660#issuecomment-2925149816
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running passthru tests, i am seeing a couple rev deps fail too:
- `python313Packages.lxml-html-clean`
- `python313Packages.pyquery`
- `valkey` flaked
- `python313Packages.mechanicalsoup`

I suspect some of those are also caused by libxml2 2.14.x update.
