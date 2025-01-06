From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lomiri.lomiri-schemas: 0.1.5 -> 0.1.6
Date: Mon, 06 Jan 2025 18:32:34 +0000
Message-ID: <370966.c2573681661@nixpkgs.nixlore.dev>
In-Reply-To: <370966@nixpkgs.nixlore.dev>
References: <370966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370966#issuecomment-2573681661
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ayatana-indicator-sound` failure I assume is the same as in #369525? Any details on that yet?

Also note that this is a schema update, so running just the builds won't really reveal any issues. And `<pkg>.passthru.tests` which would involve VM tests that actually test if everything works are still not run automatically by `nixpkgs-review`.
