From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] icu: 73.2 -> 74.1
Date: Wed, 24 Jan 2024 17:20:19 +0000
Message-ID: <264932.c1908587283@nixpkgs.nixlore.dev>
In-Reply-To: <264932@nixpkgs.nixlore.dev>
References: <264932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264932#issuecomment-1908587283
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this is an intended failure. This is a case where it makes sense to refactor into `icuVersions.*` (like `nixVersions.*`), instead of exposing each version individually in the top-level packages (though you'll want backwards compatibility aliases).
